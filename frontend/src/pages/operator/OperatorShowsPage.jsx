import { useState, useMemo } from 'react';
import { useQuery, useMutation } from '@tanstack/react-query';
import { Link } from 'react-router';
import { getTheatres, getScreensByTheatre } from '../../features/theatres/api/theatresApi';
import { getShows, createShow } from '../../features/shows/api/showsApi';
import { getMovies } from '../../features/movies/api/moviesApi';
import { useAuth } from '../../context/useAuth';
import { useToast } from '../../context/useToast';
import { Calendar, Plus, Clock, Tv } from 'lucide-react';
import { Button } from '../../components/ui/Button';
import { Badge } from '../../components/ui/Badge';
import { Modal } from '../../components/ui/Modal';
import { LoadingState } from '../../components/ui/LoadingState';

export function OperatorShowsPage() {
  const { user } = useAuth();
  const toast = useToast();

  const [newShowModalOpen, setNewShowModalOpen] = useState(false);
  const [newShowMovieId, setNewShowMovieId] = useState('');
  const [newShowScreenId, setNewShowScreenId] = useState('');
  const [newShowDate, setNewShowDate] = useState(new Date().toISOString().split('T')[0]);
  const [newShowStartTime, setNewShowStartTime] = useState('14:30');
  const [newShowEndTime, setNewShowEndTime] = useState('17:15');
  const [newShowFormat, setNewShowFormat] = useState('2D');
  const [newShowLanguage, setNewShowLanguage] = useState('Telugu');

  // Fetch Theatres
  const { data: theatres = [] } = useQuery({
    queryKey: ['theatres'],
    queryFn: () => getTheatres(),
  });

  const activeTheatre = useMemo(() => {
    if (user?.theatreId) {
      return theatres.find((t) => t.theatreId === user.theatreId) || theatres[0] || null;
    }
    return theatres[0] || null;
  }, [theatres, user]);

  const effectiveTheatreId = activeTheatre?.theatreId || '';

  // Fetch Screens
  const { data: screens = [] } = useQuery({
    queryKey: ['theatreScreens', effectiveTheatreId],
    queryFn: () => getScreensByTheatre(effectiveTheatreId),
    enabled: Boolean(effectiveTheatreId),
  });

  // Fetch Movies
  const { data: movies = [] } = useQuery({
    queryKey: ['movies'],
    queryFn: () => getMovies(),
  });

  // Fetch Shows
  const {
    data: shows = [],
    isLoading: isShowsLoading,
    refetch: refetchShows,
  } = useQuery({
    queryKey: ['theatreShows', effectiveTheatreId],
    queryFn: () => getShows({ theatreId: effectiveTheatreId }),
    enabled: Boolean(effectiveTheatreId),
  });

  // Create Show Mutation
  const createShowMutation = useMutation({
    mutationFn: () => {
      const screenIdToUse = newShowScreenId || (screens[0]?.screenId);
      const movieIdToUse = newShowMovieId || (movies[0]?.movieId);

      if (!movieIdToUse || !screenIdToUse) {
        throw new Error('Please select both a movie and a screen.');
      }
      const startIso = `${newShowDate}T${newShowStartTime}:00+05:30`;
      const endIso = `${newShowDate}T${newShowEndTime}:00+05:30`;

      return createShow({
        theatreId: effectiveTheatreId,
        screenId: screenIdToUse,
        movieId: movieIdToUse,
        startTime: startIso,
        endTime: endIso,
        format: newShowFormat,
        language: newShowLanguage,
      });
    },
    onSuccess: () => {
      toast.success('Show scheduled successfully');
      setNewShowModalOpen(false);
      refetchShows();
    },
    onError: (err) => {
      toast.error(err.message || 'Failed to schedule show');
    },
  });

  return (
    <div className="space-y-6 max-w-7xl mx-auto">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-white/10 pb-5">
        <div>
          <h1 className="text-2xl font-black text-white tracking-tight flex items-center gap-2.5">
            <Calendar className="w-6 h-6 text-amber-500" />
            <span>Show Programming &amp; Scheduling</span>
          </h1>
          <p className="text-xs text-zinc-400 mt-1">
            Program daily film schedules and timeslots for <strong className="text-white">{activeTheatre?.name}</strong>.
          </p>
        </div>

        <Button
          variant="primary"
          size="sm"
          onClick={() => {
            if (movies.length > 0 && !newShowMovieId) setNewShowMovieId(movies[0].movieId);
            if (screens.length > 0 && !newShowScreenId) setNewShowScreenId(screens[0].screenId);
            setNewShowModalOpen(true);
          }}
          className="gap-1.5 bg-amber-600 hover:bg-amber-500 text-xs self-start sm:self-auto"
        >
          <Plus className="w-3.5 h-3.5" />
          <span>Schedule New Show</span>
        </Button>
      </div>

      {/* Shows List */}
      {isShowsLoading ? (
        <LoadingState message="Loading scheduled shows..." />
      ) : shows.length === 0 ? (
        <div className="p-12 text-center border border-white/10 rounded-2xl bg-[#121620]">
          <Calendar className="w-8 h-8 text-zinc-600 mx-auto mb-2" />
          <h3 className="text-sm font-bold text-white">No Shows Scheduled</h3>
          <p className="text-xs text-zinc-400 mt-1">Click Schedule New Show above to program upcoming movie showtimes.</p>
        </div>
      ) : (
        <div className="space-y-3">
          {shows.map((sh) => {
            const m = movies.find((mov) => mov.movieId === sh.movieId);
            const scr = screens.find((s) => s.screenId === sh.screenId);
            const dt = sh.startTime ? new Date(sh.startTime) : null;

            return (
              <div
                key={sh.showId}
                className="p-5 rounded-2xl border border-white/10 bg-[#121620] flex flex-col sm:flex-row sm:items-center justify-between gap-4 hover:border-white/20 transition"
              >
                <div className="space-y-1.5">
                  <div className="flex items-center gap-2 flex-wrap">
                    <h3 className="font-bold text-white text-base">
                      {m?.title || 'Scheduled Movie Feature'}
                    </h3>
                    <Badge variant="brand" className="text-[10px]">
                      {sh.format || '2D'}
                    </Badge>
                    <Badge variant="outline" className="text-[10px]">
                      {sh.language || 'Telugu'}
                    </Badge>
                  </div>

                  <div className="flex flex-wrap items-center gap-3 text-xs text-zinc-400">
                    <span className="flex items-center gap-1 text-zinc-300 font-semibold">
                      <Tv className="w-3.5 h-3.5 text-amber-400" />
                      {scr?.screenName || 'Screen Audi'}
                    </span>
                    <span>&bull;</span>
                    <span>
                      {dt
                        ? dt.toLocaleDateString('en-IN', {
                            weekday: 'short',
                            day: 'numeric',
                            month: 'short',
                          })
                        : 'Date'}
                    </span>
                    <span>&bull;</span>
                    <span className="text-white font-bold flex items-center gap-1">
                      <Clock className="w-3 h-3 text-red-500" />
                      {dt
                        ? dt.toLocaleTimeString('en-IN', {
                            hour: '2-digit',
                            minute: '2-digit',
                            hour12: true,
                          })
                        : 'Time'}
                    </span>
                  </div>
                </div>

                <div className="flex items-center gap-2 self-start sm:self-auto">
                  <Link to="/operator/pricing">
                    <Button variant="outline" size="sm" className="border-white/20 text-xs">
                      Pricing Rules
                    </Button>
                  </Link>
                  <Link to="/operator/occupancy">
                    <Button variant="outline" size="sm" className="border-white/20 text-xs text-amber-400 hover:text-amber-300">
                      Live Monitor
                    </Button>
                  </Link>
                </div>
              </div>
            );
          })}
        </div>
      )}

      {/* Modal: Schedule Show */}
      <Modal
        isOpen={newShowModalOpen}
        onClose={() => setNewShowModalOpen(false)}
        title="Schedule Movie Show"
      >
        <div className="space-y-4">
          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">Movie</label>
            <select
              value={newShowMovieId}
              onChange={(e) => setNewShowMovieId(e.target.value)}
              className="w-full h-11 px-3 rounded-xl border border-white/10 bg-[#121620] text-white text-sm outline-none"
            >
              {movies.map((m) => (
                <option key={m.movieId} value={m.movieId}>
                  {m.title} ({m.language})
                </option>
              ))}
            </select>
          </div>

          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">Auditorium Screen</label>
            <select
              value={newShowScreenId}
              onChange={(e) => setNewShowScreenId(e.target.value)}
              className="w-full h-11 px-3 rounded-xl border border-white/10 bg-[#121620] text-white text-sm outline-none"
            >
              {screens.map((scr) => (
                <option key={scr.screenId} value={scr.screenId}>
                  {scr.screenName} (Cap: {scr.totalCapacity || 100})
                </option>
              ))}
            </select>
          </div>

          <div className="grid grid-cols-3 gap-3">
            <div className="space-y-1.5">
              <label className="text-xs font-semibold uppercase text-zinc-400">Show Date</label>
              <input
                type="date"
                value={newShowDate}
                onChange={(e) => setNewShowDate(e.target.value)}
                className="w-full h-11 px-3 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
              />
            </div>

            <div className="space-y-1.5">
              <label className="text-xs font-semibold uppercase text-zinc-400">Format</label>
              <select
                value={newShowFormat}
                onChange={(e) => setNewShowFormat(e.target.value)}
                className="w-full h-11 px-3 rounded-xl border border-white/10 bg-[#121620] text-white text-sm outline-none"
              >
                <option value="2D">2D</option>
                <option value="3D">3D</option>
                <option value="IMAX">IMAX</option>
                <option value="4DX">4DX</option>
              </select>
            </div>

            <div className="space-y-1.5">
              <label className="text-xs font-semibold uppercase text-zinc-400">Language</label>
              <select
                value={newShowLanguage}
                onChange={(e) => setNewShowLanguage(e.target.value)}
                className="w-full h-11 px-3 rounded-xl border border-white/10 bg-[#121620] text-white text-sm outline-none"
              >
                <option value="Telugu">Telugu</option>
                <option value="Hindi">Hindi</option>
                <option value="English">English</option>
                <option value="Tamil">Tamil</option>
                <option value="Malayalam">Malayalam</option>
                <option value="Kannada">Kannada</option>
              </select>
            </div>
          </div>

          <div className="grid grid-cols-2 gap-3">
            <div className="space-y-1.5">
              <label className="text-xs font-semibold uppercase text-zinc-400">Start Time</label>
              <input
                type="time"
                value={newShowStartTime}
                onChange={(e) => setNewShowStartTime(e.target.value)}
                className="w-full h-11 px-3 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
              />
            </div>

            <div className="space-y-1.5">
              <label className="text-xs font-semibold uppercase text-zinc-400">End Time</label>
              <input
                type="time"
                value={newShowEndTime}
                onChange={(e) => setNewShowEndTime(e.target.value)}
                className="w-full h-11 px-3 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
              />
            </div>
          </div>

          <div className="flex justify-end gap-3 pt-3">
            <Button variant="outline" onClick={() => setNewShowModalOpen(false)}>
              Cancel
            </Button>
            <Button
              variant="primary"
              onClick={() => createShowMutation.mutate()}
              isLoading={createShowMutation.isPending}
              className="bg-amber-600 hover:bg-amber-500"
            >
              Publish Showtime
            </Button>
          </div>
        </div>
      </Modal>
    </div>
  );
}

export default OperatorShowsPage;

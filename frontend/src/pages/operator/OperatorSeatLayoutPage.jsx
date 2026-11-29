import { useState, useMemo } from 'react';
import { useQuery } from '@tanstack/react-query';
import { getTheatres, getScreensByTheatre, getPhysicalSeatsByScreen } from '../../features/theatres/api/theatresApi';
import { useAuth } from '../../context/useAuth';
import { Layers, Tv } from 'lucide-react';
import { LoadingState } from '../../components/ui/LoadingState';

export function OperatorSeatLayoutPage() {
  const { user } = useAuth();
  const [selectedScreenId, setSelectedScreenId] = useState('');

  // 1. Fetch Theatres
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

  // 2. Fetch Screens
  const { data: screens = [] } = useQuery({
    queryKey: ['theatreScreens', effectiveTheatreId],
    queryFn: () => getScreensByTheatre(effectiveTheatreId),
    enabled: Boolean(effectiveTheatreId),
    onSuccess: (data) => {
      if (data.length > 0 && !selectedScreenId) {
        setSelectedScreenId(data[0].screenId);
      }
    },
  });

  const activeScreen = useMemo(() => {
    return screens.find((s) => s.screenId === selectedScreenId) || screens[0] || null;
  }, [screens, selectedScreenId]);

  const effectiveScreenId = activeScreen?.screenId || '';

  // 3. Fetch Physical Seats
  const { data: physicalSeats = [], isLoading: isSeatsLoading } = useQuery({
    queryKey: ['screenSeats', effectiveScreenId],
    queryFn: () => getPhysicalSeatsByScreen(effectiveScreenId),
    enabled: Boolean(effectiveScreenId),
  });

  return (
    <div className="space-y-6 max-w-7xl mx-auto">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-white/10 pb-5">
        <div>
          <h1 className="text-2xl font-black text-white tracking-tight flex items-center gap-2.5">
            <Layers className="w-6 h-6 text-amber-500" />
            <span>Auditorium Physical Seat Blueprint</span>
          </h1>
          <p className="text-xs text-zinc-400 mt-1">
            Physical seat configuration and category tiers for <strong className="text-white">{activeTheatre?.name}</strong>.
          </p>
        </div>

        {/* Screen Selector Dropdown */}
        <div className="flex items-center gap-2.5 bg-[#121620] border border-white/10 p-2 rounded-xl">
          <Tv className="w-4 h-4 text-amber-400" />
          <span className="text-xs text-zinc-400 font-medium">Screen:</span>
          <select
            value={selectedScreenId || effectiveScreenId}
            onChange={(e) => setSelectedScreenId(e.target.value)}
            className="bg-transparent text-white text-xs font-semibold outline-none cursor-pointer pr-2"
          >
            {screens.map((s) => (
              <option key={s.screenId} value={s.screenId} className="bg-zinc-900 text-white">
                {s.screenName}
              </option>
            ))}
          </select>
        </div>
      </div>

      {isSeatsLoading ? (
        <LoadingState message="Loading physical seat layout..." />
      ) : physicalSeats.length === 0 ? (
        <div className="p-12 text-center border border-white/10 rounded-2xl bg-[#121620]">
          <Layers className="w-8 h-8 text-zinc-600 mx-auto mb-2" />
          <h3 className="text-sm font-bold text-white">No Physical Seats Configured</h3>
          <p className="text-xs text-zinc-400 mt-1">Select another screen or configure seats for this auditorium.</p>
        </div>
      ) : (
        <div className="space-y-6">
          {/* Seat Category Stats */}
          <div className="grid grid-cols-2 sm:grid-cols-4 gap-4">
            <div className="p-4 rounded-xl border border-white/10 bg-[#121620]">
              <span className="text-xs text-zinc-500 block">Total Capacity</span>
              <span className="text-2xl font-bold font-mono text-white">{physicalSeats.length}</span>
            </div>
            <div className="p-4 rounded-xl border border-white/10 bg-[#121620]">
              <span className="text-xs text-zinc-500 block">VIP Tier</span>
              <span className="text-2xl font-bold font-mono text-amber-400">
                {physicalSeats.filter((s) => s.seatCategory === 'VIP').length}
              </span>
            </div>
            <div className="p-4 rounded-xl border border-white/10 bg-[#121620]">
              <span className="text-xs text-zinc-500 block">Premium Tier</span>
              <span className="text-2xl font-bold font-mono text-rose-400">
                {physicalSeats.filter((s) => s.seatCategory === 'PREMIUM').length}
              </span>
            </div>
            <div className="p-4 rounded-xl border border-white/10 bg-[#121620]">
              <span className="text-xs text-zinc-500 block">Standard Tier</span>
              <span className="text-2xl font-bold font-mono text-zinc-300">
                {physicalSeats.filter((s) => s.seatCategory === 'STANDARD').length}
              </span>
            </div>
          </div>

          {/* Seat Layout Visualizer */}
          <div className="rounded-2xl border border-white/10 bg-[#121620] p-6 space-y-4">
            <div className="flex items-center justify-between pb-3 border-b border-white/10">
              <h3 className="text-sm font-bold text-white uppercase tracking-wider">
                Blueprint Layout Matrix ({activeScreen?.screenName})
              </h3>
              <div className="flex items-center gap-3 text-xs text-zinc-400">
                <span className="flex items-center gap-1.5">
                  <span className="w-2.5 h-2.5 rounded bg-amber-500/30 border border-amber-500/60" />
                  VIP
                </span>
                <span className="flex items-center gap-1.5">
                  <span className="w-2.5 h-2.5 rounded bg-rose-500/30 border border-rose-500/60" />
                  Premium
                </span>
                <span className="flex items-center gap-1.5">
                  <span className="w-2.5 h-2.5 rounded bg-white/10 border border-white/30" />
                  Standard
                </span>
              </div>
            </div>

            <div className="p-6 bg-black/40 rounded-xl overflow-x-auto">
              <div className="flex flex-wrap gap-2 max-w-4xl mx-auto justify-center">
                {physicalSeats.map((seat) => (
                  <div
                    key={seat.physicalSeatId}
                    className={`w-9 h-9 rounded-lg flex flex-col items-center justify-center text-[10px] font-bold border transition ${
                      seat.seatCategory === 'VIP'
                        ? 'bg-amber-500/10 border-amber-500/40 text-amber-300'
                        : seat.seatCategory === 'PREMIUM'
                        ? 'bg-rose-500/10 border-rose-500/40 text-rose-300'
                        : 'bg-white/5 border-white/15 text-zinc-300'
                    }`}
                    title={`${seat.seatLabel} (${seat.seatCategory})`}
                  >
                    <span>{seat.seatLabel}</span>
                  </div>
                ))}
              </div>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}

export default OperatorSeatLayoutPage;

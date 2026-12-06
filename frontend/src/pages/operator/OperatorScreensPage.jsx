import { useState, useMemo } from 'react';
import { useQuery, useMutation } from '@tanstack/react-query';
import { getTheatres, getScreensByTheatre, createScreen } from '../../features/theatres/api/theatresApi';
import { useAuth } from '../../context/useAuth';
import { useToast } from '../../context/useToast';
import { Tv, Plus } from 'lucide-react';
import { Button } from '../../components/ui/Button';
import { Badge } from '../../components/ui/Badge';
import { Modal } from '../../components/ui/Modal';
import { LoadingState } from '../../components/ui/LoadingState';

export function OperatorScreensPage() {
  const { user } = useAuth();
  const toast = useToast();
  const [newScreenModalOpen, setNewScreenModalOpen] = useState(false);
  const [newScreenName, setNewScreenName] = useState('');
  const [newScreenCapacity, setNewScreenCapacity] = useState('100');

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
  const {
    data: screens = [],
    isLoading: isScreensLoading,
    refetch: refetchScreens,
  } = useQuery({
    queryKey: ['theatreScreens', effectiveTheatreId],
    queryFn: () => getScreensByTheatre(effectiveTheatreId),
    enabled: Boolean(effectiveTheatreId),
  });

  // Create Screen Mutation
  const createScreenMutation = useMutation({
    mutationFn: () =>
      createScreen(effectiveTheatreId, {
        screenName: newScreenName.trim(),
        totalCapacity: parseInt(newScreenCapacity, 10) || 100,
      }),
    onSuccess: () => {
      toast.success('Auditorium screen added successfully');
      setNewScreenModalOpen(false);
      setNewScreenName('');
      refetchScreens();
    },
    onError: (err) => {
      toast.error(err.message || 'Failed to add screen');
    },
  });

  return (
    <div className="space-y-6 max-w-7xl mx-auto">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-white/10 pb-5">
        <div>
          <h1 className="text-2xl font-black text-white tracking-tight flex items-center gap-2.5">
            <Tv className="w-6 h-6 text-amber-500" />
            <span>Auditorium Screens Management</span>
          </h1>
          <p className="text-xs text-zinc-400 mt-1">
            Configured cinema halls for <strong className="text-white">{activeTheatre?.name}</strong>.
          </p>
        </div>

        <Button
          variant="primary"
          size="sm"
          onClick={() => setNewScreenModalOpen(true)}
          className="gap-1.5 bg-amber-600 hover:bg-amber-500 text-xs self-start sm:self-auto"
        >
          <Plus className="w-3.5 h-3.5" />
          <span>Add Auditorium Screen</span>
        </Button>
      </div>

      {/* Screens Grid */}
      {isScreensLoading ? (
        <LoadingState message="Loading cinema screens..." />
      ) : screens.length === 0 ? (
        <div className="p-12 text-center border border-white/10 rounded-2xl bg-[#121620]">
          <Tv className="w-8 h-8 text-zinc-600 mx-auto mb-2" />
          <h3 className="text-sm font-bold text-white">No Screens Configured</h3>
          <p className="text-xs text-zinc-400 mt-1">Add your first auditorium screen using the button above.</p>
        </div>
      ) : (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {screens.map((scr) => (
            <div
              key={scr.screenId}
              className="p-5 rounded-2xl border border-white/10 bg-[#121620] space-y-3 hover:border-white/20 transition group"
            >
              <div className="flex items-center justify-between">
                <h3 className="font-bold text-white text-base">{scr.screenName}</h3>
                <Badge variant="default" className="text-[10px]">
                  ACTIVE
                </Badge>
              </div>

              <div className="text-xs text-zinc-400">
                Seating Capacity: <span className="text-white font-bold">{scr.totalCapacity || 100}</span> seats
              </div>

              <div className="pt-3 border-t border-white/10 flex items-center justify-between text-[11px] text-zinc-500 font-mono">
                <span>Screen ID:</span>
                <span>{scr.screenId.substring(0, 8)}...</span>
              </div>
            </div>
          ))}
        </div>
      )}

      {/* Modal: Add Screen */}
      <Modal
        isOpen={newScreenModalOpen}
        onClose={() => setNewScreenModalOpen(false)}
        title="Add Auditorium Screen"
      >
        <div className="space-y-4">
          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">Screen Name</label>
            <input
              type="text"
              placeholder="e.g. Audi 1 (Dolby Atmos)"
              value={newScreenName}
              onChange={(e) => setNewScreenName(e.target.value)}
              className="w-full h-11 px-4 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
            />
          </div>

          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">Seat Capacity</label>
            <input
              type="number"
              value={newScreenCapacity}
              onChange={(e) => setNewScreenCapacity(e.target.value)}
              className="w-full h-11 px-4 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
            />
          </div>

          <div className="flex justify-end gap-3 pt-3">
            <Button variant="outline" onClick={() => setNewScreenModalOpen(false)}>
              Cancel
            </Button>
            <Button
              variant="primary"
              onClick={() => createScreenMutation.mutate()}
              isLoading={createScreenMutation.isPending}
              className="bg-amber-600 hover:bg-amber-500"
            >
              Create Screen
            </Button>
          </div>
        </div>
      </Modal>
    </div>
  );
}

export default OperatorScreensPage;

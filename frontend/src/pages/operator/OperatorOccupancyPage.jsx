import { useState, useMemo } from 'react';
import { useQuery } from '@tanstack/react-query';
import { getTheatres } from '../../features/theatres/api/theatresApi';
import { getShows } from '../../features/shows/api/showsApi';
import { fetchSeatInventory } from '../../features/seats/api/seatsApi';
import { useAuth } from '../../context/useAuth';
import { Percent, RefreshCw, Calendar } from 'lucide-react';
import { Button } from '../../components/ui/Button';
import { LoadingState } from '../../components/ui/LoadingState';

export function OperatorOccupancyPage() {
  const { user } = useAuth();
  const [selectedShowId, setSelectedShowId] = useState('');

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

  // Fetch Shows
  const { data: shows = [] } = useQuery({
    queryKey: ['theatreShows', effectiveTheatreId],
    queryFn: () => getShows({ theatreId: effectiveTheatreId }),
    enabled: Boolean(effectiveTheatreId),
    onSuccess: (data) => {
      if (data.length > 0 && !selectedShowId) {
        setSelectedShowId(data[0].showId);
      }
    },
  });

  const activeShow = useMemo(() => {
    return shows.find((s) => s.showId === selectedShowId) || shows[0] || null;
  }, [shows, selectedShowId]);

  const effectiveShowId = activeShow?.showId || '';

  // Fetch Live Seat Inventory with 5-second polling interval
  const {
    data: seatInventory = [],
    isLoading: isInventoryLoading,
    refetch: refetchInventory,
  } = useQuery({
    queryKey: ['showInventory', effectiveShowId],
    queryFn: () => fetchSeatInventory(effectiveShowId),
    enabled: Boolean(effectiveShowId),
    refetchInterval: 5000,
  });

  // Inventory Occupancy Calculations
  const inventoryStats = useMemo(() => {
    if (!Array.isArray(seatInventory) || seatInventory.length === 0) {
      return { total: 0, available: 0, held: 0, booked: 0, occupancyPct: 0 };
    }
    const total = seatInventory.length;
    const available = seatInventory.filter((s) => s.status === 'AVAILABLE').length;
    const held = seatInventory.filter((s) => s.status === 'HELD').length;
    const booked = seatInventory.filter((s) => s.status === 'BOOKED').length;
    const occupied = held + booked;
    const occupancyPct = total > 0 ? Math.round((occupied / total) * 100) : 0;
    return { total, available, held, booked, occupancyPct };
  }, [seatInventory]);

  return (
    <div className="space-y-6 max-w-7xl mx-auto">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-white/10 pb-5">
        <div>
          <h1 className="text-2xl font-black text-white tracking-tight flex items-center gap-2.5">
            <Percent className="w-6 h-6 text-amber-500" />
            <span>Auditorium Live Occupancy Monitor</span>
          </h1>
          <p className="text-xs text-zinc-400 mt-1">
            Real-time seat reservation tracker with automatic 5s refresh for <strong className="text-white">{activeTheatre?.name}</strong>.
          </p>
        </div>

        <div className="flex items-center gap-2.5">
          {/* Show Selector */}
          <div className="flex items-center gap-2 bg-[#121620] border border-white/10 p-2 rounded-xl">
            <Calendar className="w-4 h-4 text-amber-400" />
            <select
              value={selectedShowId || effectiveShowId}
              onChange={(e) => setSelectedShowId(e.target.value)}
              className="bg-transparent text-white text-xs font-semibold outline-none cursor-pointer max-w-[200px] truncate"
            >
              {shows.map((sh) => (
                <option key={sh.showId} value={sh.showId} className="bg-zinc-900 text-white">
                  {sh.format || '2D'} Show ({sh.startTime ? new Date(sh.startTime).toLocaleTimeString('en-IN', { hour: '2-digit', minute: '2-digit' }) : 'Time'})
                </option>
              ))}
            </select>
          </div>

          <Button
            variant="outline"
            size="sm"
            onClick={() => refetchInventory()}
            className="gap-1.5 border-white/20 text-xs"
          >
            <RefreshCw className="w-3.5 h-3.5" />
            <span>Refresh</span>
          </Button>
        </div>
      </div>

      {/* KPI Cards */}
      <div className="grid grid-cols-2 sm:grid-cols-4 gap-4">
        <div className="p-5 rounded-2xl border border-white/10 bg-[#121620] space-y-1">
          <span className="text-xs text-zinc-500 block">Total Capacity</span>
          <span className="text-2xl font-black font-mono text-white">{inventoryStats.total}</span>
        </div>
        <div className="p-5 rounded-2xl border border-white/10 bg-[#121620] space-y-1">
          <span className="text-xs text-zinc-500 block">Available Seats</span>
          <span className="text-2xl font-black font-mono text-emerald-400">{inventoryStats.available}</span>
        </div>
        <div className="p-5 rounded-2xl border border-white/10 bg-[#121620] space-y-1">
          <span className="text-xs text-zinc-500 block">In 5-Min Hold</span>
          <span className="text-2xl font-black font-mono text-amber-400">{inventoryStats.held}</span>
        </div>
        <div className="p-5 rounded-2xl border border-white/10 bg-[#121620] space-y-1">
          <span className="text-xs text-zinc-500 block">Occupancy Rate</span>
          <span className="text-2xl font-black font-mono text-red-400">{inventoryStats.occupancyPct}%</span>
        </div>
      </div>

      {/* Live Seat Matrix */}
      <div className="rounded-2xl border border-white/10 bg-[#121620] p-6 space-y-4">
        <div className="flex items-center justify-between pb-3 border-b border-white/10">
          <h3 className="text-sm font-bold text-white uppercase tracking-wider">
            Live Inventory Blueprint
          </h3>
          <div className="flex items-center gap-4 text-xs text-zinc-400">
            <span className="flex items-center gap-1.5">
              <span className="w-2.5 h-2.5 rounded bg-emerald-500/30 border border-emerald-500/60" />
              Available
            </span>
            <span className="flex items-center gap-1.5">
              <span className="w-2.5 h-2.5 rounded bg-amber-500/40 border border-amber-500/80 animate-pulse" />
              Held (5-Min Lock)
            </span>
            <span className="flex items-center gap-1.5">
              <span className="w-2.5 h-2.5 rounded bg-zinc-700 border border-zinc-600" />
              Booked
            </span>
          </div>
        </div>

        {isInventoryLoading ? (
          <LoadingState message="Connecting to live inventory stream..." />
        ) : seatInventory.length === 0 ? (
          <p className="text-xs text-zinc-500 py-8 text-center">
            No active inventory found for this show.
          </p>
        ) : (
          <div className="p-6 bg-black/40 rounded-xl overflow-x-auto">
            <div className="flex flex-wrap gap-2 max-w-4xl mx-auto justify-center">
              {seatInventory.map((item) => (
                <div
                  key={item.showSeatInventoryId}
                  className={`w-9 h-9 rounded-lg flex flex-col items-center justify-center text-[10px] font-bold border transition ${
                    item.status === 'AVAILABLE'
                      ? 'bg-emerald-500/10 border-emerald-500/30 text-emerald-400'
                      : item.status === 'HELD'
                      ? 'bg-amber-500/20 border-amber-500/40 text-amber-300 animate-pulse'
                      : 'bg-zinc-800 border-zinc-700 text-zinc-600 line-through'
                  }`}
                  title={`Seat: ${item.seatLabelSnapshot || 'Seat'} - Status: ${item.status}`}
                >
                  <span>{item.seatLabelSnapshot || 'S'}</span>
                </div>
              ))}
            </div>
          </div>
        )}
      </div>
    </div>
  );
}

export default OperatorOccupancyPage;

import { useState } from 'react';
import { useQuery, useMutation } from '@tanstack/react-query';
import { getTheatres, createTheatre } from '../../features/theatres/api/theatresApi';
import { useToast } from '../../context/useToast';
import { Button } from '../../components/ui/Button';
import { Badge } from '../../components/ui/Badge';
import { Modal } from '../../components/ui/Modal';
import { LoadingState } from '../../components/ui/LoadingState';
import { Building2, Plus, MapPin, Search } from 'lucide-react';

export function AdminTheatresPage() {
  const toast = useToast();
  const [searchTerm, setSearchTerm] = useState('');
  const [newTheatreModalOpen, setNewTheatreModalOpen] = useState(false);

  // Form states
  const [theatreName, setTheatreName] = useState('');
  const [theatreCity, setTheatreCity] = useState('Vijayawada');
  const [theatreAddress, setTheatreAddress] = useState('');

  // Fetch Theatres
  const {
    data: theatres = [],
    isLoading: isTheatresLoading,
    refetch: refetchTheatres,
  } = useQuery({
    queryKey: ['theatres'],
    queryFn: () => getTheatres(),
  });

  // Create Theatre Mutation
  const createTheatreMutation = useMutation({
    mutationFn: () => {
      return createTheatre({
        name: theatreName.trim(),
        city: theatreCity.trim(),
        address: theatreAddress.trim(),
      });
    },
    onSuccess: () => {
      toast.success('Theatre onboarded successfully');
      setNewTheatreModalOpen(false);
      setTheatreName('');
      setTheatreAddress('');
      refetchTheatres();
    },
    onError: (err) => {
      toast.error(err.message || 'Failed to onboard theatre');
    },
  });

  const filteredTheatres = theatres.filter((t) =>
    t.name?.toLowerCase().includes(searchTerm.toLowerCase()) ||
    t.city?.toLowerCase().includes(searchTerm.toLowerCase()) ||
    t.address?.toLowerCase().includes(searchTerm.toLowerCase())
  );

  return (
    <div className="space-y-6 max-w-7xl mx-auto">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-white/10 pb-5">
        <div>
          <h1 className="text-2xl font-black text-white tracking-tight flex items-center gap-2.5">
            <Building2 className="w-6 h-6 text-amber-500" />
            <span>Theatres &amp; Multiplex Network</span>
          </h1>
          <p className="text-xs text-zinc-400 mt-1">
            Verified cinema partner venues, multiplex halls, and exhibition footprints.
          </p>
        </div>

        <Button
          variant="primary"
          size="sm"
          onClick={() => setNewTheatreModalOpen(true)}
          className="gap-1.5 bg-amber-600 hover:bg-amber-500 text-xs self-start sm:self-auto"
        >
          <Plus className="w-3.5 h-3.5" />
          <span>Onboard Multiplex Venue</span>
        </Button>
      </div>

      {/* Filter / Search Bar */}
      <div className="flex items-center gap-3">
        <div className="relative flex-1 max-w-md">
          <input
            type="text"
            placeholder="Search network by cinema name, city, or address..."
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            className="w-full bg-[#121620] border border-white/10 rounded-xl pl-9 pr-4 py-2 text-xs text-white placeholder-zinc-500 outline-none focus:border-amber-500"
          />
          <Search className="w-4 h-4 text-zinc-500 absolute left-3 top-2.5" />
        </div>
        <span className="text-xs text-zinc-500">
          Showing {filteredTheatres.length} of {theatres.length} partner cinemas
        </span>
      </div>

      {/* Theatres Grid */}
      {isTheatresLoading ? (
        <LoadingState message="Loading theatres network..." />
      ) : filteredTheatres.length === 0 ? (
        <div className="p-12 text-center border border-white/10 rounded-2xl bg-[#121620]">
          <Building2 className="w-8 h-8 text-zinc-600 mx-auto mb-2" />
          <h3 className="text-sm font-bold text-white">No Theatres Found</h3>
          <p className="text-xs text-zinc-400 mt-1">Onboard a new theatre above or adjust your search filter.</p>
        </div>
      ) : (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {filteredTheatres.map((t) => (
            <div
              key={t.theatreId}
              className="p-5 rounded-2xl border border-white/10 bg-[#121620] space-y-3 hover:border-white/20 transition group"
            >
              <div className="flex items-start justify-between gap-2">
                <h3 className="font-bold text-white text-base leading-snug">{t.name}</h3>
                <Badge variant="default" className="text-[10px]">
                  {t.city}
                </Badge>
              </div>

              <div className="flex items-center gap-1.5 text-xs text-zinc-400">
                <MapPin className="w-3.5 h-3.5 text-red-500 shrink-0" />
                <span>{t.address || 'Central City'}</span>
              </div>

              <div className="pt-3 border-t border-white/10 flex items-center justify-between text-xs">
                <span className="text-zinc-500 font-mono text-[10px]">
                  ID: {t.theatreId.substring(0, 8)}...
                </span>
                <span className="text-emerald-400 font-medium text-[11px]">Verified Partner</span>
              </div>
            </div>
          ))}
        </div>
      )}

      {/* Modal: Onboard Theatre */}
      <Modal
        isOpen={newTheatreModalOpen}
        onClose={() => setNewTheatreModalOpen(false)}
        title="Onboard Multiplex Theatre"
      >
        <div className="space-y-4">
          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">Theatre Name</label>
            <input
              type="text"
              placeholder="e.g. INOX LEPL Icon"
              value={theatreName}
              onChange={(e) => setTheatreName(e.target.value)}
              required
              className="w-full h-11 px-4 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
            />
          </div>

          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">City</label>
            <input
              type="text"
              value={theatreCity}
              onChange={(e) => setTheatreCity(e.target.value)}
              className="w-full h-11 px-4 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
            />
          </div>

          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">Address / Location</label>
            <input
              type="text"
              placeholder="e.g. MG Road, Patamata"
              value={theatreAddress}
              onChange={(e) => setTheatreAddress(e.target.value)}
              className="w-full h-11 px-4 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
            />
          </div>

          <div className="flex justify-end gap-3 pt-3">
            <Button variant="outline" onClick={() => setNewTheatreModalOpen(false)}>
              Cancel
            </Button>
            <Button
              variant="primary"
              onClick={() => createTheatreMutation.mutate()}
              isLoading={createTheatreMutation.isPending}
              className="bg-amber-600 hover:bg-amber-500"
            >
              Onboard Theatre
            </Button>
          </div>
        </div>
      </Modal>
    </div>
  );
}

export default AdminTheatresPage;

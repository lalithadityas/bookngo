import { useState, useMemo } from 'react';
import { useQuery, useMutation } from '@tanstack/react-query';
import { getTheatres } from '../../features/theatres/api/theatresApi';
import { getShows, getShowPricing, updateShowPricing, getCancellationPolicyByShow } from '../../features/shows/api/showsApi';
import { useAuth } from '../../context/useAuth';
import { useToast } from '../../context/useToast';
import { DollarSign, Shield, Edit, Calendar } from 'lucide-react';
import { Button } from '../../components/ui/Button';
import { Badge } from '../../components/ui/Badge';
import { Modal } from '../../components/ui/Modal';
import { LoadingState } from '../../components/ui/LoadingState';

export function OperatorPricingPage() {
  const { user } = useAuth();
  const toast = useToast();

  const [selectedShowId, setSelectedShowId] = useState('');
  const [pricingEditOpen, setPricingEditOpen] = useState(false);
  const [vipPrice, setVipPrice] = useState('350');
  const [premiumPrice, setPremiumPrice] = useState('250');
  const [standardPrice, setStandardPrice] = useState('180');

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

  // Fetch Show Pricing
  const { data: showPricing = [], isLoading: isPricingLoading, refetch: refetchPricing } = useQuery({
    queryKey: ['showPricing', effectiveShowId],
    queryFn: () => getShowPricing(effectiveShowId),
    enabled: Boolean(effectiveShowId),
  });

  // Fetch Cancellation Policy
  const { data: cancellationPolicy } = useQuery({
    queryKey: ['cancellationPolicy', effectiveShowId],
    queryFn: () => getCancellationPolicyByShow(effectiveShowId),
    enabled: Boolean(effectiveShowId),
  });

  // Update Show Pricing Mutation
  const updatePricingMutation = useMutation({
    mutationFn: () => {
      const pricingList = [
        { seatCategory: 'VIP', price: parseFloat(vipPrice) },
        { seatCategory: 'PREMIUM', price: parseFloat(premiumPrice) },
        { seatCategory: 'STANDARD', price: parseFloat(standardPrice) },
      ];
      return updateShowPricing(effectiveShowId, pricingList);
    },
    onSuccess: () => {
      toast.success('Show category pricing updated');
      setPricingEditOpen(false);
      refetchPricing();
    },
    onError: (err) => {
      toast.error(err.message || 'Failed to update pricing');
    },
  });

  return (
    <div className="space-y-6 max-w-7xl mx-auto">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b border-white/10 pb-5">
        <div>
          <h1 className="text-2xl font-black text-white tracking-tight flex items-center gap-2.5">
            <DollarSign className="w-6 h-6 text-emerald-400" />
            <span>Pricing Rules &amp; Cancellation Policies</span>
          </h1>
          <p className="text-xs text-zinc-400 mt-1">
            Category pricing tiers (VIP, Premium, Standard) and customer refund boundaries for <strong className="text-white">{activeTheatre?.name}</strong>.
          </p>
        </div>

        {/* Show Selector */}
        <div className="flex items-center gap-2.5 bg-[#121620] border border-white/10 p-2 rounded-xl">
          <Calendar className="w-4 h-4 text-emerald-400" />
          <span className="text-xs text-zinc-400 font-medium">Show:</span>
          <select
            value={selectedShowId || effectiveShowId}
            onChange={(e) => setSelectedShowId(e.target.value)}
            className="bg-transparent text-white text-xs font-semibold outline-none cursor-pointer pr-2 max-w-[220px] truncate"
          >
            {shows.map((sh) => (
              <option key={sh.showId} value={sh.showId} className="bg-zinc-900 text-white">
                {sh.format || '2D'} Show ({sh.startTime ? new Date(sh.startTime).toLocaleTimeString('en-IN', { hour: '2-digit', minute: '2-digit' }) : 'Time'})
              </option>
            ))}
          </select>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        {/* Category Pricing Card */}
        <div className="rounded-2xl border border-white/10 bg-[#121620] p-6 space-y-5">
          <div className="flex items-center justify-between border-b border-white/10 pb-3">
            <div>
              <h2 className="text-base font-bold text-white flex items-center gap-2">
                <DollarSign className="w-4 h-4 text-emerald-400" />
                <span>Show Category Pricing</span>
              </h2>
              <p className="text-xs text-zinc-400 mt-0.5">Authoritative seat pricing rules</p>
            </div>

            <Button
              variant="outline"
              size="sm"
              onClick={() => setPricingEditOpen(true)}
              className="gap-1 border-white/20 text-xs"
            >
              <Edit className="w-3.5 h-3.5" />
              <span>Edit Pricing</span>
            </Button>
          </div>

          {isPricingLoading ? (
            <LoadingState message="Loading pricing..." />
          ) : showPricing.length === 0 ? (
            <p className="text-xs text-zinc-500 py-6 text-center">
              No custom pricing assigned. Click Edit Pricing to set category rates.
            </p>
          ) : (
            <div className="space-y-3">
              {showPricing.map((pr) => (
                <div
                  key={pr.showPricingId || pr.seatCategory}
                  className="p-4 rounded-xl border border-white/10 bg-white/[0.02] flex items-center justify-between"
                >
                  <span className="font-semibold text-white text-sm">{pr.seatCategory} Tier</span>
                  <span className="font-mono font-bold text-emerald-400 text-base">
                    ₹{Number(pr.price).toLocaleString('en-IN')}
                  </span>
                </div>
              ))}
            </div>
          )}
        </div>

        {/* Cancellation Policy Card */}
        <div className="rounded-2xl border border-white/10 bg-[#121620] p-6 space-y-5">
          <div className="border-b border-white/10 pb-3">
            <h2 className="text-base font-bold text-white flex items-center gap-2">
              <Shield className="w-4 h-4 text-red-500" />
              <span>Cancellation Policy</span>
            </h2>
            <p className="text-xs text-zinc-400 mt-0.5">Customer refund deadline rules</p>
          </div>

          <div className="space-y-3 text-xs text-zinc-300">
            <div className="flex justify-between items-center p-4 rounded-xl bg-white/[0.02] border border-white/10">
              <span>Policy Type:</span>
              <Badge variant="success">{cancellationPolicy?.policyType || 'CANCELLABLE'}</Badge>
            </div>

            {cancellationPolicy?.cancellationDeadline && (
              <div className="flex justify-between items-center p-4 rounded-xl bg-white/[0.02] border border-white/10">
                <span>Cancellation Cutoff:</span>
                <span className="font-mono text-zinc-200">
                  {new Date(cancellationPolicy.cancellationDeadline).toLocaleString('en-IN')}
                </span>
              </div>
            )}

            <div className="flex justify-between items-center p-4 rounded-xl bg-white/[0.02] border border-white/10">
              <span>Policy Status:</span>
              <Badge variant="outline">{cancellationPolicy?.status || 'ACTIVE'}</Badge>
            </div>
          </div>
        </div>
      </div>

      {/* Modal: Edit Pricing */}
      <Modal
        isOpen={pricingEditOpen}
        onClose={() => setPricingEditOpen(false)}
        title="Update Category Pricing"
      >
        <div className="space-y-4">
          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">VIP Price (₹)</label>
            <input
              type="number"
              value={vipPrice}
              onChange={(e) => setVipPrice(e.target.value)}
              className="w-full h-11 px-4 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
            />
          </div>

          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">Premium Price (₹)</label>
            <input
              type="number"
              value={premiumPrice}
              onChange={(e) => setPremiumPrice(e.target.value)}
              className="w-full h-11 px-4 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
            />
          </div>

          <div className="space-y-1.5">
            <label className="text-xs font-semibold uppercase text-zinc-400">Standard Price (₹)</label>
            <input
              type="number"
              value={standardPrice}
              onChange={(e) => setStandardPrice(e.target.value)}
              className="w-full h-11 px-4 rounded-xl border border-white/10 bg-white/[0.04] text-white text-sm outline-none"
            />
          </div>

          <div className="flex justify-end gap-3 pt-3">
            <Button variant="outline" onClick={() => setPricingEditOpen(false)}>
              Cancel
            </Button>
            <Button
              variant="primary"
              onClick={() => updatePricingMutation.mutate()}
              isLoading={updatePricingMutation.isPending}
              className="bg-emerald-600 hover:bg-emerald-500"
            >
              Save Pricing
            </Button>
          </div>
        </div>
      </Modal>
    </div>
  );
}

export default OperatorPricingPage;

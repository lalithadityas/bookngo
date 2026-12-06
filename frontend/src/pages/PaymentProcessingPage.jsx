import { useState, useEffect, useMemo, useRef } from 'react';
import { useParams, useSearchParams, useNavigate } from 'react-router';
import { useQuery, useMutation } from '@tanstack/react-query';
import { getPaymentStatus, reconcilePayment } from '../features/payment/api/paymentApi';
import { getBookingById } from '../features/booking/api/bookingApi';
import { fetchShowById } from '../features/shows/api/showsAndTheatresApi';
import { useToast } from '../context/useToast';
import { Button } from '../components/ui/Button';
import { Badge } from '../components/ui/Badge';
import {
  Loader2,
  XCircle,
  AlertTriangle,
  RefreshCw,
  Clock,
  ShieldCheck,
  ArrowRight,
  RotateCcw,
} from 'lucide-react';

export function PaymentProcessingPage() {
  const { bookingId } = useParams();
  const [searchParams] = useSearchParams();
  const paymentId = searchParams.get('paymentId');
  const navigate = useNavigate();
  const toast = useToast();
  const hasHandledSuccess = useRef(false);
  const toastRef = useRef(toast);
  const confirmationStateRef = useRef(null);

  const [graceSecondsRemaining, setGraceSecondsRemaining] = useState(120); // 2-minute grace window
  const [pollCount, setPollCount] = useState(0);
  const [redirectProgress, setRedirectProgress] = useState(0);

  // 2-minute payment window countdown
  useEffect(() => {
    const timer = setInterval(() => {
      setGraceSecondsRemaining((prev) => {
        if (prev <= 1) {
          clearInterval(timer);
          return 0;
        }
        return prev - 1;
      });
    }, 1000);
    return () => clearInterval(timer);
  }, []);

  // Poll payment status every 2 seconds until terminal
  const {
    data: paymentData,
    refetch: refetchStatus,
  } = useQuery({
    queryKey: ['paymentStatus', paymentId],
    queryFn: async () => {
      if (!paymentId) throw new Error('Payment ID is missing in query parameters');
      const res = await getPaymentStatus(paymentId);
      setPollCount((c) => c + 1);
      return res;
    },
    enabled: Boolean(paymentId),
    refetchInterval: (query) => {
      const status = query.state.data?.status;
      // Stop polling on terminal states: SUCCESS, FAILURE, CANCELLED, TIMEOUT
      if (['SUCCESS', 'FAILURE', 'CANCELLED', 'TIMEOUT'].includes(status)) {
        return false;
      }
      return 2000; // Poll every 2 seconds
    },
    refetchIntervalInBackground: true,
  });

  // Fetch booking details for context
  const { data: bookingData } = useQuery({
    queryKey: ['booking', bookingId],
    queryFn: () => getBookingById(bookingId),
    enabled: Boolean(bookingId),
  });

  const { data: show } = useQuery({
    queryKey: ['show', bookingData?.showId],
    queryFn: ({ signal }) => fetchShowById(bookingData.showId, { signal }),
    enabled: Boolean(bookingData?.showId),
  });

  const status = paymentData?.status || 'PENDING';

  useEffect(() => {
    toastRef.current = toast;
  }, [toast]);

  useEffect(() => {
    confirmationStateRef.current = { bookingData, paymentData, show };
  }, [bookingData, paymentData, show]);

  // Handle SUCCESS transition
  useEffect(() => {
    if (status !== 'SUCCESS') return undefined;

    if (!hasHandledSuccess.current) {
      hasHandledSuccess.current = true;
      toastRef.current.success('Payment verified successfully! Generating your tickets...');
    }

    const frame = requestAnimationFrame(() => setRedirectProgress(100));
    const timeout = setTimeout(() => {
      navigate(`/confirmation/${bookingId}`, {
        replace: true,
        state: confirmationStateRef.current,
      });
    }, 1500);

    return () => {
      cancelAnimationFrame(frame);
      clearTimeout(timeout);
    };
  }, [status, bookingId, navigate]);

  const openConfirmation = () => {
    navigate(`/confirmation/${bookingId}`, {
      replace: true,
      state: confirmationStateRef.current,
    });
  };

  // Reconcile mutation for UNKNOWN or TIMEOUT
  const reconcileMutation = useMutation({
    mutationFn: () => reconcilePayment(paymentId),
    onSuccess: (data) => {
      toast.info(`Status refreshed: ${data.status || 'Updated'}`);
      refetchStatus();
    },
    onError: (err) => {
      toast.error(err.message || 'Failed to reconcile payment status.');
    },
  });

  const formattedTimer = useMemo(() => {
    const m = Math.floor(graceSecondsRemaining / 60);
    const s = graceSecondsRemaining % 60;
    return `${String(m).padStart(2, '0')}:${String(s).padStart(2, '0')}`;
  }, [graceSecondsRemaining]);

  return (
    <div className="min-h-[85vh] bg-[#060608] text-white py-8 sm:py-12 px-4 sm:px-6 lg:px-8">
      <div className={`mx-auto ${status === 'SUCCESS' ? 'max-w-lg' : 'max-w-xl'}`}>
        {/* Progress Step Header */}
        <div className="flex items-center justify-center gap-3 text-[10px] sm:text-xs tracking-wide text-[#64697D] font-medium mb-6">
          <span>01 Seats</span>
          <span>&bull;</span>
          <span>02 Checkout</span>
          <span>&bull;</span>
          <span className="text-red-400 font-semibold">03 Payment Processing</span>
          <span>&bull;</span>
          <span>04 Ticket</span>
        </div>

        {/* Processing Card */}
        <div className="rounded-3xl border border-white/[0.08] bg-[#0F1015] p-6 sm:p-8 shadow-[0_24px_70px_rgba(0,0,0,0.85)] backdrop-blur-xl relative overflow-hidden">
          <div className="absolute top-0 left-0 right-0 h-px bg-gradient-to-r from-transparent via-red-500/60 to-transparent" />

          {/* Grace Timer Banner */}
          {status !== 'SUCCESS' && status !== 'FAILURE' && status !== 'CANCELLED' && (
            <div className="mb-6 flex items-center justify-between rounded-xl bg-red-500/[0.06] border border-red-500/20 px-4 py-2.5 text-xs text-[#A1A6B8]">
              <div className="flex items-center gap-2">
                <Clock className="w-4 h-4 text-red-400 animate-pulse" />
                <span>Payment Confirmation Window:</span>
              </div>
              <span className="font-metadata font-bold text-red-300 text-sm">{formattedTimer}</span>
            </div>
          )}

          {/* STATE: PENDING / INITIATED */}
          {['INITIATED', 'PENDING'].includes(status) && (
            <div className="text-center py-6">
              <div className="relative mx-auto w-24 h-24 mb-6 flex items-center justify-center">
                {/* Radar pulse rings */}
                <div className="absolute inset-0 rounded-full border border-red-500/30 animate-ping opacity-75" />
                <div className="absolute inset-2 rounded-full border border-red-500/20 animate-pulse" />
                <div className="w-16 h-16 rounded-full bg-red-600/20 border border-red-500/40 flex items-center justify-center">
                  <Loader2 className="w-8 h-8 text-red-500 animate-spin" />
                </div>
              </div>

              <Badge variant="brand" className="mb-3 px-3 py-1 text-xs">
                AWAITING CONFIRMATION
              </Badge>

              <h2 className="text-2xl font-bold tracking-tight text-white mb-2 font-heading">
                Verifying Payment with Provider
              </h2>
              <p className="text-sm text-[#8E92A4] max-w-md mx-auto mb-6">
                Please keep this window open while we communicate with the gateway. Your seats are
                protected while the transaction confirms.
              </p>

              {/* Polling heartbeat indicator */}
              <div className="inline-flex items-center gap-2 rounded-full bg-white/5 px-3 py-1 text-xs text-zinc-400">
                <span className="w-2 h-2 rounded-full bg-emerald-500 animate-pulse" />
                <span>Live Status Check #{pollCount}</span>
              </div>
            </div>
          )}

          {/* STATE: SUCCESS */}
          {status === 'SUCCESS' && (
            <div className="relative text-center py-3">
              <div className="absolute -top-8 left-1/2 h-48 w-64 -translate-x-1/2 rounded-full bg-[radial-gradient(ellipse,rgba(229,9,20,0.14)_0%,rgba(16,185,129,0.08)_38%,transparent_72%)] blur-2xl pointer-events-none" />
              <div className="relative mx-auto mb-5 flex h-20 w-20 items-center justify-center">
                <svg viewBox="0 0 80 80" className="absolute inset-0 h-full w-full" aria-hidden="true">
                  <circle cx="40" cy="40" r="35" fill="rgba(229,9,20,0.08)" stroke="rgba(229,9,20,0.35)" strokeWidth="1.5" />
                  <circle cx="40" cy="40" r="30" fill="none" stroke="rgba(16,185,129,0.38)" strokeWidth="1.5" strokeDasharray="5 6" />
                  <path
                    d="M25 41.5 35 51l20-22"
                    fill="none"
                    stroke="#E50914"
                    strokeWidth="4"
                    strokeLinecap="round"
                    strokeLinejoin="round"
                    strokeDasharray="40"
                    strokeDashoffset="40"
                    className="animate-[checkmark-draw_500ms_ease-out_forwards]"
                  />
                </svg>
              </div>

              <span className="relative mb-3 inline-flex items-center gap-1.5 rounded-full border border-red-500/25 bg-red-500/[0.08] px-3 py-1 text-[10px] font-semibold tracking-[0.16em] text-red-300">
                <ShieldCheck className="h-3.5 w-3.5 text-emerald-300" />
                PAYMENT VERIFIED
              </span>

              <h2 className="text-2xl sm:text-3xl font-bold tracking-tight text-white mb-2 font-heading">
                Booking Confirmed
              </h2>
              <p className="text-sm text-[#8E92A4] mb-5">
                Payment received. Your cinema pass is ready.
              </p>

              <div
                role="progressbar"
                aria-label="Redirecting to ticket pass"
                aria-valuemin={0}
                aria-valuemax={100}
                aria-valuenow={redirectProgress}
                className="h-1 overflow-hidden rounded-full bg-white/[0.07]"
              >
                <div
                  className="h-full rounded-full bg-[#E50914] shadow-[0_0_12px_rgba(229,9,20,0.7)] transition-[width] duration-[1500ms] ease-linear"
                  style={{ width: `${redirectProgress}%` }}
                />
              </div>
              <p className="mt-2 text-[11px] text-[#64697D]">
                Redirecting to your ticket pass...
              </p>

              <Button
                variant="primary"
                onClick={openConfirmation}
                rightIcon={<ArrowRight className="h-4 w-4" />}
                className="mt-5 w-full inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-xl bg-[#E50914] hover:bg-[#ff1e29] shadow-[0_8px_24px_rgba(229,9,20,0.35)]"
              >
                Open Ticket Pass
              </Button>

              <div className="mt-6 grid grid-cols-3 gap-3 border-t border-white/[0.07] pt-4 text-left">
                <div className="min-w-0">
                  <span className="block text-[9px] uppercase tracking-wider text-[#64697D]">Booking Ref</span>
                  <span className="mt-1 block truncate font-metadata text-[10px] text-[#A1A6B8]">
                    {bookingId}
                  </span>
                </div>
                <div className="min-w-0">
                  <span className="block text-[9px] uppercase tracking-wider text-[#64697D]">Payment Ref</span>
                  <span className="mt-1 block truncate font-metadata text-[10px] text-[#A1A6B8]">
                    {paymentData?.paymentId || paymentId || '—'}
                  </span>
                </div>
                <div className="min-w-0 text-right">
                  <span className="block text-[9px] uppercase tracking-wider text-[#64697D]">Total Paid</span>
                  <span className="mt-1 block truncate font-metadata text-[10px] font-semibold text-white">
                    {bookingData?.totalAmount != null
                      ? `₹${Number(bookingData.totalAmount).toLocaleString('en-IN')}`
                      : '—'}
                  </span>
                </div>
              </div>
            </div>
          )}

          {/* STATE: FAILURE */}
          {status === 'FAILURE' && (
            <div className="text-center py-6">
              <div className="mx-auto w-20 h-20 rounded-full bg-rose-500/20 border border-rose-500/40 flex items-center justify-center mb-6">
                <XCircle className="w-12 h-12 text-rose-400" />
              </div>

              <Badge variant="danger" className="mb-3 px-3 py-1 text-xs">
                PAYMENT FAILED
              </Badge>

              <h2 className="text-2xl font-bold tracking-tight text-white mb-2">
                Transaction Declined
              </h2>
              <p className="text-sm text-zinc-400 max-w-md mx-auto mb-6">
                {paymentData?.failureReason ||
                  'The bank or payment provider declined the charge. No money was deducted from your account.'}
              </p>

              <div className="flex flex-col sm:flex-row gap-3">
                <Button
                  variant="primary"
                  onClick={() => navigate(`/checkout/${bookingId}`)}
                  className="flex-1 inline-flex items-center justify-center gap-2 whitespace-nowrap"
                >
                  <RotateCcw className="w-4 h-4" />
                  <span>Try Payment Again</span>
                </Button>
                <Button
                  variant="outline"
                  onClick={() => navigate('/movies')}
                  className="flex-1 inline-flex items-center justify-center gap-2 whitespace-nowrap"
                >
                  Browse Movies
                </Button>
              </div>
            </div>
          )}

          {/* STATE: CANCELLED */}
          {status === 'CANCELLED' && (
            <div className="text-center py-6">
              <div className="mx-auto w-20 h-20 rounded-full bg-zinc-500/20 border border-zinc-500/40 flex items-center justify-center mb-6">
                <XCircle className="w-12 h-12 text-zinc-400" />
              </div>

              <Badge variant="default" className="mb-3 px-3 py-1 text-xs">
                PAYMENT CANCELLED
              </Badge>

              <h2 className="text-2xl font-bold tracking-tight text-white mb-2">
                Payment Was Cancelled
              </h2>
              <p className="text-sm text-zinc-400 max-w-md mx-auto mb-6">
                The transaction was cancelled before completion. Your seat hold will be released automatically.
              </p>

              <Button
                variant="primary"
                onClick={() => navigate('/movies')}
                className="w-full inline-flex items-center justify-center gap-2 whitespace-nowrap"
              >
                Return to Discovery
              </Button>
            </div>
          )}

          {/* STATE: TIMEOUT / UNKNOWN */}
          {['TIMEOUT', 'UNKNOWN'].includes(status) && (
            <div className="text-center py-6">
              <div className="mx-auto w-20 h-20 rounded-full bg-amber-500/20 border border-amber-500/40 flex items-center justify-center mb-6">
                <AlertTriangle className="w-12 h-12 text-amber-400" />
              </div>

              <Badge variant="warning" className="mb-3 px-3 py-1 text-xs">
                STATUS PENDING RECONCILIATION
              </Badge>

              <h2 className="text-2xl font-bold tracking-tight text-white mb-2">
                Payment Verification Delayed
              </h2>
              <p className="text-sm text-zinc-400 max-w-md mx-auto mb-6">
                The gateway response took longer than expected. If your bank account was debited, your
                booking is safe and will update once reconciled. Please do not repay immediately.
              </p>

              <div className="flex flex-col gap-3">
                <Button
                  variant="primary"
                  onClick={() => reconcileMutation.mutate()}
                  isLoading={reconcileMutation.isPending}
                  className="w-full inline-flex items-center justify-center gap-2 whitespace-nowrap"
                >
                  <RefreshCw className="w-4 h-4" />
                  <span>Reconcile Payment Status</span>
                </Button>
                <div className="flex gap-3">
                  <Button
                    variant="outline"
                    onClick={() => navigate('/history')}
                    className="flex-1 inline-flex items-center justify-center gap-2 whitespace-nowrap"
                  >
                    View My Bookings
                  </Button>
                  <Button
                    variant="ghost"
                    onClick={() => refetchStatus()}
                    className="flex-1 inline-flex items-center justify-center gap-2 whitespace-nowrap"
                  >
                    Check Again
                  </Button>
                </div>
              </div>
            </div>
          )}

          {/* Order Details Metadata Footer */}
          {status !== 'SUCCESS' && (
            <div className="mt-8 pt-6 border-t border-white/10 text-xs text-zinc-400 space-y-2">
            <div className="flex justify-between items-center">
              <span>Booking Reference:</span>
              <span className="font-metadata text-white font-medium">{bookingId}</span>
            </div>
            {paymentId && (
              <div className="flex justify-between items-center">
                <span>Payment Reference:</span>
                <span className="font-metadata text-zinc-300">{paymentId}</span>
              </div>
            )}
            {bookingData?.totalAmount != null && (
              <div className="flex justify-between items-center">
                <span>Total Amount:</span>
                <span className="text-white font-semibold font-metadata">
                  {bookingData.currency || 'INR'} {Number(bookingData.totalAmount).toLocaleString('en-IN')}
                </span>
              </div>
            )}
            </div>
          )}
        </div>

        {/* Security Assurance */}
        {status !== 'SUCCESS' && (
        <div className="mt-6 flex items-center justify-center gap-2 text-xs text-zinc-500">
          <ShieldCheck className="w-4 h-4 text-emerald-500" />
          <span>256-Bit Encrypted Cinema Payment Gateway Protocol</span>
        </div>
        )}
      </div>
    </div>
  );
}

export default PaymentProcessingPage;

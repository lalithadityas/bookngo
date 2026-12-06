import { Check } from 'lucide-react';

const DEFAULT_STEPS = [
  { step: 1, label: 'Choose a Movie', shortLabel: 'Movie' },
  { step: 2, label: 'Choose Seats', shortLabel: 'Seats' },
  { step: 3, label: 'Purchase', shortLabel: 'Purchase' },
  { step: 4, label: 'Complete', shortLabel: 'Ticket' },
];

export function ProgressIndicator({
  currentStep = 1,
  steps = DEFAULT_STEPS,
  className = '',
}) {
  return (
    <nav
      aria-label="Booking Progress"
      className={`w-full py-3 border-b border-white/[0.06] bg-[#060608]/70 backdrop-blur-xl ${className}`}
    >
      <div className="max-w-4xl mx-auto px-4 sm:px-6">
        <ol className="flex items-center justify-between relative">
          {/* Background connecting line */}
          <div className="absolute left-6 right-6 top-1/2 -translate-y-1/2 h-px bg-white/[0.08] -z-0" />

          {steps.map((item) => {
            const isCompleted = item.step < currentStep;
            const isCurrent = item.step === currentStep;

            return (
              <li
                key={item.step}
                className="relative z-10 flex flex-col items-center group"
              >
                <div
                  className={`w-7 h-7 rounded-full flex items-center justify-center font-semibold text-[10px] transition-all duration-200 ${
                    isCompleted
                      ? 'bg-[#E50914] text-white shadow-[0_0_16px_rgba(229,9,20,0.28)]'
                      : isCurrent
                        ? 'bg-[#111218] border-2 border-red-500 text-red-400 shadow-[0_0_16px_rgba(229,9,20,0.18)] scale-110'
                        : 'bg-[#111218] border border-white/[0.08] text-[#64697D]'
                  }`}
                >
                  {isCompleted ? (
                    <Check className="w-4 h-4 stroke-[3]" />
                  ) : (
                    <span>0{item.step}</span>
                  )}
                </div>

                <span
                  className={`text-[10px] sm:text-xs font-medium tracking-wide mt-1.5 text-center transition-colors ${
                    isCurrent
                      ? 'text-white'
                      : isCompleted
                        ? 'text-[#A1A6B8]'
                        : 'text-[#64697D]'
                  }`}
                >
                  <span className="hidden sm:inline">{item.label}</span>
                  <span className="sm:hidden">{item.shortLabel || item.label}</span>
                </span>
              </li>
            );
          })}
        </ol>
      </div>
    </nav>
  );
}

export default ProgressIndicator;

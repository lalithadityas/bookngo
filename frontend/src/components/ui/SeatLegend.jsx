export function SeatLegend({
  categories = [],
  currencySymbol = '₹',
  className = '',
}) {
  return (
    <div
      className={`flex flex-wrap items-center justify-center gap-4 sm:gap-6 py-3 px-4 bg-[#111218]/90 backdrop-blur-xl border border-white/[0.07] rounded-2xl text-xs shadow-[0_12px_30px_rgba(0,0,0,0.35)] ${className}`}
      aria-label="Seat availability legend"
    >
      <div className="flex items-center gap-2">
        <span className="w-5 h-5 rounded-t-lg rounded-b-sm border border-white/15 bg-[#161822]" aria-hidden="true" />
        <span className="text-[#A1A6B8] font-medium">Available</span>
      </div>

      <div className="flex items-center gap-2">
        <span className="w-5 h-5 rounded-t-lg rounded-b-sm bg-[#E50914] border border-red-400 shadow-[0_0_12px_rgba(229,9,20,0.4)]" aria-hidden="true" />
        <span className="text-white font-semibold">Selected</span>
      </div>

      <div className="flex items-center gap-2">
        <span className="w-5 h-5 rounded-t-lg rounded-b-sm border border-amber-500/40 bg-amber-500/[0.06] opacity-60" aria-hidden="true" />
        <span className="text-[#8E92A4] font-medium">Held</span>
      </div>

      <div className="flex items-center gap-2">
        <span className="relative w-5 h-5 rounded-t-lg rounded-b-sm bg-white/[0.03] border border-white/[0.05] opacity-50 overflow-hidden" aria-hidden="true">
          <span className="absolute left-0 top-1/2 w-full border-t border-white/20 -rotate-45" />
        </span>
        <span className="text-[#64697D] font-medium">Sold</span>
      </div>

      {categories.length > 0 && (
        <div className="hidden md:flex items-center gap-3 pl-4 border-l border-white/[0.08]">
          {categories.map((cat) => (
            <span
              key={cat.tier || cat.name}
              className="text-[11px] font-semibold text-[#8E92A4]"
            >
              <span className="text-[#A1A6B8]">{cat.tier || cat.name}:</span>{' '}
              <span className="text-red-400 font-metadata">
                {currencySymbol}{cat.price}
              </span>
            </span>
          ))}
        </div>
      )}
    </div>
  );
}

export default SeatLegend;

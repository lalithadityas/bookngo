import { Link } from 'react-router';
import { Film, MapPin } from 'lucide-react';

const STOREFRONT_CITIES = [
  'Vijayawada',
  'Bengaluru',
  'Hyderabad',
  'Mumbai',
  'Delhi',
  'Chennai',
];

export function Footer({ selectedCity = 'Vijayawada', onCityChange }) {
  return (
    <footer className="mt-auto border-t border-white/[0.06] bg-[#050507] pt-12 text-[#A1A6B8] sm:pt-14">
      <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
        <div className="grid grid-cols-1 gap-10 border-b border-white/[0.06] pb-10 sm:grid-cols-2 lg:grid-cols-5 lg:gap-8">
          <div className="space-y-4 sm:col-span-2">
            <Link to="/" className="inline-flex items-center gap-2.5">
              <span className="flex h-9 w-9 items-center justify-center rounded-xl border border-red-500/25 bg-red-600/15 text-[#E50914]">
                <Film className="h-4 w-4" />
              </span>
              <span className="text-xl font-extrabold tracking-tight text-white">
                BookNGo<span className="text-[#E50914]">.</span>
              </span>
            </Link>
            <p className="max-w-sm text-xs leading-relaxed text-[#8E92A4]">
              Your next great night at the movies starts here. Discover films, find a seat, and make it a night to remember.
            </p>
            <p className="inline-flex items-center gap-2 text-[10px] font-medium uppercase tracking-[0.12em] text-[#64697D]">
              <span className="h-1.5 w-1.5 rounded-full bg-[#E50914]" />
              Made for the big screen
            </p>
          </div>

          <div className="space-y-3">
            <h2 className="text-[10px] font-semibold uppercase tracking-[0.16em] text-white">
              Discover
            </h2>
            <ul className="space-y-2.5 text-xs">
              <li><Link to="/" className="transition-colors hover:text-white cinema-transition">Home</Link></li>
              <li><Link to="/movies" className="transition-colors hover:text-white cinema-transition">Movies</Link></li>
              <li><Link to="/#availability" className="transition-colors hover:text-white cinema-transition">Theatres</Link></li>
            </ul>
          </div>

          <div className="space-y-3">
            <h2 className="inline-flex items-center gap-1.5 text-[10px] font-semibold uppercase tracking-[0.16em] text-white">
              <MapPin className="h-3 w-3 text-red-400" />
              Your city
            </h2>
            <ul className="grid grid-cols-2 gap-x-3 gap-y-2.5 text-xs">
              {STOREFRONT_CITIES.map((city) => (
                <li key={city}>
                  <Link
                    to="/"
                    onClick={() => onCityChange?.(city)}
                    aria-current={selectedCity === city ? 'page' : undefined}
                    className={`transition-colors cinema-transition ${
                      selectedCity === city ? 'text-red-400' : 'hover:text-white'
                    }`}
                  >
                    {city}
                  </Link>
                </li>
              ))}
            </ul>
          </div>

          <div className="space-y-3">
            <h2 className="text-[10px] font-semibold uppercase tracking-[0.16em] text-white">
              Your account
            </h2>
            <ul className="space-y-2.5 text-xs">
              <li><Link to="/history" className="transition-colors hover:text-white cinema-transition">My Bookings</Link></li>
              <li><Link to="/profile" className="transition-colors hover:text-white cinema-transition">Profile</Link></li>
              <li><Link to="/payments/history" className="transition-colors hover:text-white cinema-transition">Payment History</Link></li>
              <li><Link to="/tickets" className="transition-colors hover:text-white cinema-transition">Digital Tickets</Link></li>
            </ul>
          </div>
        </div>

        <div className="flex flex-col gap-3 py-5 text-[10px] text-[#64697D] sm:flex-row sm:items-center sm:justify-between">
          <p>© {new Date().getFullYear()} BookNGo India. Every seat has a story.</p>
          <div className="flex items-center gap-3 font-metadata uppercase tracking-wider">
            <span>Secure booking</span>
            <span className="text-red-500/70">•</span>
            <span>Built for cinema</span>
          </div>
        </div>
      </div>
    </footer>
  );
}

export default Footer;

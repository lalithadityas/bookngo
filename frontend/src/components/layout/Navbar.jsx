import { useEffect, useRef, useState } from 'react';
import { Link, useLocation, useNavigate } from 'react-router';
import {
  ChevronDown,
  Film,
  MapPin,
  Menu,
  Search,
  X,
} from 'lucide-react';
import { useAuth } from '../../context/useAuth';
import { AccountDrawer } from './AccountDrawer';

const SUPPORTED_CITIES = [
  'Vijayawada',
  'Bengaluru',
  'Hyderabad',
  'Mumbai',
  'Delhi',
  'Chennai',
];

export function Navbar({ selectedCity = 'Vijayawada', onCityChange }) {
  const { isAuthenticated, user, isAdmin, isOperator } = useAuth();
  const [searchQuery, setSearchQuery] = useState('');
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [accountDrawerOpen, setAccountDrawerOpen] = useState(false);
  const searchInputRef = useRef(null);
  const navigate = useNavigate();
  const location = useLocation();

  const handleSearchSubmit = (event) => {
    event.preventDefault();
    if (searchQuery.trim()) {
      navigate(`/movies?title=${encodeURIComponent(searchQuery.trim())}`);
      setSearchQuery('');
      setMobileMenuOpen(false);
    }
  };

  useEffect(() => {
    const handleShortcut = (event) => {
      const target = event.target;
      const isTyping =
        target instanceof HTMLElement &&
        (target.isContentEditable || ['INPUT', 'TEXTAREA', 'SELECT'].includes(target.tagName));

      if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === 'k') {
        event.preventDefault();
        searchInputRef.current?.focus();
      } else if (
        event.key === '/' &&
        !isTyping &&
        window.matchMedia('(min-width: 768px)').matches
      ) {
        event.preventDefault();
        searchInputRef.current?.focus();
      }
    };

    document.addEventListener('keydown', handleShortcut);
    return () => document.removeEventListener('keydown', handleShortcut);
  }, []);

  const displayName = user?.fullName || 'Customer';
  const displayInitials = displayName
    .split(' ')
    .map((part) => part[0])
    .join('')
    .slice(0, 2)
    .toUpperCase();
  const navLinks = [
    { to: '/movies', label: 'Movies', active: location.pathname.startsWith('/movies') },
    {
      to: '/#availability',
      label: 'Theatres',
      active: location.pathname === '/' && location.hash === '#availability',
    },
    {
      to: '/history',
      label: 'My Bookings',
      active: location.pathname.startsWith('/history'),
    },
  ];

  const renderNavLink = ({ to, label, active }) => (
    <Link
      key={label}
      to={to}
      aria-current={active ? 'page' : undefined}
      onClick={() => setMobileMenuOpen(false)}
      className={`group relative whitespace-nowrap py-2 text-xs font-medium transition-colors cinema-transition ${
        active ? 'text-white' : 'text-[#A1A6B8] hover:text-white'
      }`}
    >
      {label}
      <span
        className={`absolute inset-x-0 -bottom-1 h-0.5 origin-left rounded-full bg-[#E50914] transition-transform duration-300 cinema-transition ${
          active ? 'scale-x-100' : 'scale-x-0 group-hover:scale-x-100'
        }`}
      />
    </Link>
  );

  const renderPortalLinks = (isMobile = false) => (
    <>
      {isAdmin && (
        <Link
          to="/admin/dashboard"
          onClick={() => isMobile && setMobileMenuOpen(false)}
          className={isMobile
            ? 'rounded-xl px-3 py-2.5 text-xs font-semibold text-[#A1A6B8] transition hover:bg-white/[0.05] hover:text-white'
            : 'hidden whitespace-nowrap rounded-full border border-white/[0.08] px-2.5 py-1.5 text-[10px] font-semibold text-[#A1A6B8] transition hover:border-red-500/30 hover:text-white lg:inline-flex'}
        >
          Admin
        </Link>
      )}
      {isOperator && !isAdmin && (
        <Link
          to="/operator/dashboard"
          onClick={() => isMobile && setMobileMenuOpen(false)}
          className={isMobile
            ? 'rounded-xl px-3 py-2.5 text-xs font-semibold text-[#A1A6B8] transition hover:bg-white/[0.05] hover:text-white'
            : 'hidden whitespace-nowrap rounded-full border border-white/[0.08] px-2.5 py-1.5 text-[10px] font-semibold text-[#A1A6B8] transition hover:border-red-500/30 hover:text-white xl:inline-flex'}
        >
          Operator
        </Link>
      )}
    </>
  );

  return (
    <>
      <header className="sticky top-0 z-50 h-16 border-b border-white/[0.06] bg-[#060608]/80 text-white backdrop-blur-xl">
        <div className="mx-auto flex h-full max-w-[1600px] items-center gap-3 px-4 sm:gap-5 sm:px-6 lg:px-8">
          <div className="flex shrink-0 items-center gap-3 sm:gap-4">
            <Link to="/" className="group inline-flex items-center gap-2.5">
              <span className="flex h-9 w-9 items-center justify-center rounded-xl border border-red-500/30 bg-gradient-to-br from-red-600 to-red-800 text-white shadow-[0_4px_18px_rgba(229,9,20,0.24)] transition-transform duration-300 cinema-transition group-hover:scale-105">
                <Film className="h-[18px] w-[18px]" />
              </span>
              <span className="hidden text-[19px] font-extrabold tracking-[-0.04em] sm:inline-flex">
                BookNGo<span className="text-[#E50914]">.</span>
              </span>
            </Link>

            <div className="hidden items-center gap-2 rounded-full border border-white/10 bg-white/[0.04] px-3.5 py-1.5 transition-colors cinema-transition hover:bg-white/[0.08] sm:flex">
              <MapPin className="h-3.5 w-3.5 text-[#A1A6B8]" />
              <span className="relative flex h-2 w-2">
                <span className="absolute inline-flex h-full w-full animate-ping rounded-full bg-red-500/60" />
                <span className="relative inline-flex h-2 w-2 rounded-full bg-[#E50914]" />
              </span>
              <select
                value={selectedCity}
                onChange={(event) => onCityChange?.(event.target.value)}
                aria-label="Select your city"
                className="max-w-[108px] cursor-pointer appearance-none bg-transparent pr-0.5 text-xs font-medium text-white outline-none"
              >
                {SUPPORTED_CITIES.map((city) => (
                  <option key={city} value={city} className="bg-[#0F1015] text-white">
                    {city}
                  </option>
                ))}
              </select>
              <ChevronDown className="h-3 w-3 text-[#64697D]" />
            </div>
          </div>

          <form
            onSubmit={handleSearchSubmit}
            role="search"
            className="relative mx-auto hidden w-full max-w-md flex-1 items-center md:flex"
          >
            <Search className="pointer-events-none absolute left-4 h-4 w-4 text-[#64697D]" />
            <input
              ref={searchInputRef}
              type="search"
              placeholder="Search movies, languages..."
              value={searchQuery}
              onChange={(event) => setSearchQuery(event.target.value)}
              aria-label="Search movies and languages"
              className="h-10 w-full rounded-full border border-white/[0.08] bg-[#111218] pl-11 pr-16 text-xs text-white outline-none transition-all cinema-transition placeholder:text-[#64697D] focus:border-red-500/50 focus:shadow-[0_0_20px_rgba(229,9,20,0.15)]"
            />
            <kbd className="pointer-events-none absolute right-3 rounded-md border border-white/[0.08] bg-white/[0.04] px-1.5 py-0.5 font-metadata text-[9px] text-[#64697D]">
              ⌘K /
            </kbd>
          </form>

          <nav aria-label="Main navigation" className="ml-auto hidden items-center gap-5 lg:flex">
            {navLinks.map(renderNavLink)}
          </nav>

          <div className="hidden shrink-0 items-center gap-2 lg:flex">
            {renderPortalLinks()}
            {isAuthenticated ? (
              <button
                type="button"
                onClick={() => setAccountDrawerOpen(true)}
                aria-label="Open account menu"
                className="group inline-flex h-9 items-center gap-2 rounded-full border border-white/[0.08] bg-white/[0.04] pl-1 pr-3 transition-colors cinema-transition hover:border-white/[0.14] hover:bg-white/[0.08]"
              >
                <span className="flex h-7 w-7 items-center justify-center rounded-full bg-[#E50914] text-[10px] font-bold text-white">
                  {displayInitials}
                </span>
                <span className="max-w-[90px] truncate text-xs font-medium text-[#A1A6B8] group-hover:text-white">
                  {user?.fullName || 'Account'}
                </span>
                <ChevronDown className="h-3 w-3 text-[#64697D]" />
              </button>
            ) : (
              <Link
                to="/login"
                className="inline-flex h-9 items-center justify-center rounded-full bg-[#E50914] px-5 text-xs font-semibold text-white shadow-[0_4px_14px_rgba(229,9,20,0.4)] transition-all cinema-transition hover:-translate-y-0.5 hover:bg-[#ff1e29] hover:shadow-[0_6px_20px_rgba(229,9,20,0.48)]"
              >
                Sign In
              </Link>
            )}
          </div>

          <div className="ml-auto flex shrink-0 items-center gap-2 lg:hidden">
            {isAuthenticated ? (
              <button
                type="button"
                onClick={() => setAccountDrawerOpen(true)}
                aria-label="Open account menu"
                className="flex h-8 w-8 items-center justify-center rounded-full bg-[#E50914] text-[10px] font-bold text-white"
              >
                {displayInitials}
              </button>
            ) : (
              <Link
                to="/login"
                className="rounded-full bg-[#E50914] px-3.5 py-2 text-[11px] font-semibold text-white shadow-[0_4px_14px_rgba(229,9,20,0.3)] sm:hidden"
              >
                Sign In
              </Link>
            )}
            <button
              type="button"
              onClick={() => setMobileMenuOpen((open) => !open)}
              aria-label={mobileMenuOpen ? 'Close navigation menu' : 'Open navigation menu'}
              aria-expanded={mobileMenuOpen}
              className="flex h-9 w-9 items-center justify-center rounded-full border border-white/[0.08] text-[#A1A6B8] transition-colors hover:bg-white/[0.06] hover:text-white"
            >
              {mobileMenuOpen ? <X className="h-4 w-4" /> : <Menu className="h-4 w-4" />}
            </button>
          </div>
        </div>

        {mobileMenuOpen && (
          <div className="absolute inset-x-0 top-[calc(100%-1px)] border-b border-white/[0.07] bg-[#0F1015]/95 p-4 shadow-2xl shadow-black/50 backdrop-blur-xl lg:hidden">
            <form onSubmit={handleSearchSubmit} role="search" className="relative mb-4 md:hidden">
              <Search className="pointer-events-none absolute left-3.5 top-1/2 h-4 w-4 -translate-y-1/2 text-[#64697D]" />
              <input
                type="search"
                placeholder="Search movies..."
                value={searchQuery}
                onChange={(event) => setSearchQuery(event.target.value)}
                aria-label="Search movies"
                className="h-10 w-full rounded-full border border-white/[0.08] bg-[#111218] pl-10 pr-4 text-xs text-white outline-none focus:border-red-500/50"
              />
            </form>

            <label className="mb-3 flex items-center justify-between rounded-xl border border-white/[0.06] bg-white/[0.03] px-3 py-2.5 text-xs text-[#A1A6B8] sm:hidden">
              <span className="flex items-center gap-2"><MapPin className="h-3.5 w-3.5 text-red-400" />City</span>
              <select
                value={selectedCity}
                onChange={(event) => onCityChange?.(event.target.value)}
                aria-label="Select your city"
                className="max-w-[150px] bg-transparent text-right text-xs text-white outline-none"
              >
                {SUPPORTED_CITIES.map((city) => (
                  <option key={city} value={city} className="bg-[#0F1015] text-white">{city}</option>
                ))}
              </select>
            </label>

            <nav aria-label="Mobile navigation" className="grid gap-1">
              {navLinks.map(({ to, label, active }) => (
                <Link
                  key={label}
                  to={to}
                  onClick={() => setMobileMenuOpen(false)}
                  aria-current={active ? 'page' : undefined}
                  className={`rounded-xl px-3 py-2.5 text-xs font-medium transition-colors ${
                    active ? 'bg-red-600/10 text-red-400' : 'text-[#A1A6B8] hover:bg-white/[0.05] hover:text-white'
                  }`}
                >
                  {label}
                </Link>
              ))}
              {renderPortalLinks(true)}
            </nav>
          </div>
        )}
      </header>

      <AccountDrawer
        isOpen={accountDrawerOpen}
        onClose={() => setAccountDrawerOpen(false)}
      />
    </>
  );
}

export default Navbar;

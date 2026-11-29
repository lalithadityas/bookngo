import { useState } from 'react';
import { useQuery } from '@tanstack/react-query';
import { Link, NavLink, Outlet, useNavigate } from 'react-router';
import {
  Activity,
  Building2,
  Calendar,
  ChevronRight,
  DollarSign,
  ExternalLink,
  Film,
  Layers,
  LayoutDashboard,
  LogOut,
  Menu,
  Percent,
  Plus,
  Search,
  Server,
  Shield,
  Tv,
  X,
} from 'lucide-react';
import { useAuth } from '../../context/useAuth';
import { getTheatres } from '../../features/theatres/api/theatresApi';

const ADMIN_ITEMS = [
  { path: '/admin/dashboard', label: 'Overview', icon: LayoutDashboard },
  { path: '/admin/movies', label: 'Movies Catalog', icon: Film },
  { path: '/admin/theatres', label: 'Theatres Network', icon: Building2 },
  { path: '/admin/services', label: 'Platform Topology', icon: Server },
];

const OPERATOR_ITEMS = [
  { path: '/operator/dashboard', label: 'Cinema Overview', icon: LayoutDashboard },
  { path: '/operator/shows', label: 'Show Scheduling', icon: Calendar },
  { path: '/operator/screens', label: 'Auditorium Screens', icon: Tv },
  { path: '/operator/seat-layout', label: 'Seat Layout', icon: Layers },
  { path: '/operator/pricing', label: 'Pricing & Policies', icon: DollarSign },
  { path: '/operator/occupancy', label: 'Live Occupancy', icon: Percent },
];

export function DashboardShell({ role }) {
  const { user, logout, isAdmin } = useAuth();
  const navigate = useNavigate();
  const [mobileSidebarOpen, setMobileSidebarOpen] = useState(false);
  const isOperator = role === 'operator';
  const { data: theatres = [] } = useQuery({
    queryKey: ['theatres'],
    queryFn: () => getTheatres(),
    enabled: isOperator,
  });
  const activeTheatre = theatres.find((theatre) => theatre.theatreId === user?.theatreId) || theatres[0];
  const title = isOperator ? 'Cinema Operator' : 'BookNGo Administrator';
  const roleBadge = isOperator ? 'OPERATOR' : 'ROOT';
  const assignedTheatre = user?.theatreName || activeTheatre?.name || 'Partner Multiplex Cinema';
  const initials = (user?.fullName || title)
    .split(' ')
    .map((part) => part[0])
    .join('')
    .slice(0, 2)
    .toUpperCase();
  const primaryAction = isOperator
    ? { to: '/operator/shows', label: 'Schedule Show' }
    : { to: '/admin/movies', label: 'Add Movie' };
  const secondaryAction = isOperator
    ? { to: '/operator/screens', label: 'Manage Screens' }
    : { to: '/admin/theatres', label: 'Onboard Theatre' };
  const statusLink = isOperator ? '/operator/occupancy' : '/admin/services';
  const navigationItems = isOperator ? OPERATOR_ITEMS : ADMIN_ITEMS;
  const crossRoleLink = isOperator
    ? (isAdmin ? { to: '/admin/dashboard', label: 'Root Admin Portal', icon: Shield } : null)
    : { to: '/operator/dashboard', label: 'Cinema Operator Portal', icon: Tv };
  const CrossRoleIcon = crossRoleLink?.icon;

  const handleLogout = () => {
    logout();
    navigate('/');
  };

  return (
    <div className="min-h-screen bg-[#08080A] text-[#F8FAFC] md:flex">
      {mobileSidebarOpen && (
        <button
          type="button"
          className="fixed inset-0 z-40 bg-black/70 md:hidden"
          aria-label="Close navigation menu"
          onClick={() => setMobileSidebarOpen(false)}
        />
      )}

      <aside
        className={`fixed inset-y-0 left-0 z-50 flex w-64 flex-col border-r border-white/[0.05] bg-[#0B0B0E] transition-transform duration-200 md:sticky md:top-0 md:h-screen md:translate-x-0 ${
          mobileSidebarOpen ? 'translate-x-0' : '-translate-x-full'
        }`}
      >
        <div className="flex min-h-0 flex-1 flex-col overflow-y-auto px-4 pb-4 pt-5">
          <div className="mb-6 flex items-center justify-between">
            <Link
              to={isOperator ? '/operator/dashboard' : '/admin/dashboard'}
              className="flex items-center gap-3 px-1"
              onClick={() => setMobileSidebarOpen(false)}
            >
              <span className="flex h-9 w-9 items-center justify-center rounded-xl border border-red-500/25 bg-red-600/15 text-[#E50914]">
                <Film className="h-[18px] w-[18px]" />
              </span>
              <span className="text-lg font-black tracking-tight text-[#F8FAFC]">
                BookNGo<span className="text-[#E50914]">.</span>
              </span>
            </Link>
            <button
              type="button"
              onClick={() => setMobileSidebarOpen(false)}
              className="flex h-8 w-8 items-center justify-center rounded-lg border border-white/[0.08] text-[#8E92A4] md:hidden"
              aria-label="Close dashboard navigation"
            >
              <X className="h-4 w-4" />
            </button>
          </div>

          <div className="mb-7 flex items-center gap-3 rounded-xl border border-white/[0.06] bg-[#111115] p-3">
            <span className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full border border-red-500/30 bg-red-600/15 text-xs font-bold text-red-400">
              {initials}
            </span>
            <span className="min-w-0 flex-1">
              <span className="block truncate text-xs font-semibold text-[#F8FAFC]">{title}</span>
              <span className="mt-1 block truncate text-[10px] text-[#8E92A4]">
                {user?.fullName || user?.email || 'BookNGo'}
              </span>
            </span>
            <span className="rounded-md border border-red-500/25 bg-red-600/10 px-1.5 py-1 text-[9px] font-bold tracking-wider text-red-400">
              {roleBadge}
            </span>
          </div>

          <nav aria-label={`${title} navigation`} className="space-y-6">
            <div>
              <p className="mb-2 px-3 text-[9px] font-bold uppercase tracking-[0.16em] text-[#8E92A4]">
                {isOperator ? 'Cinema Operations' : 'Admin Functions'}
              </p>
              <div className="space-y-1">
                {navigationItems.map(({ path, label, icon: Icon }) => (
                  <NavLink
                    key={path}
                    to={path}
                    onClick={() => setMobileSidebarOpen(false)}
                    className={({ isActive }) =>
                      `group relative flex min-h-10 items-center gap-3 rounded-lg border px-3 text-xs font-medium transition-colors ${
                        isActive
                          ? 'border-red-500/15 text-[#F8FAFC]'
                          : 'border-transparent text-[#8E92A4] hover:border-white/[0.05] hover:bg-white/[0.03] hover:text-[#F8FAFC]'
                      }`
                    }
                    style={({ isActive }) =>
                      isActive
                        ? {
                            background:
                              'linear-gradient(90deg, rgba(229,9,20,0.22) 0%, rgba(229,9,20,0.02) 100%)',
                          }
                        : undefined
                    }
                  >
                    {({ isActive }) => (
                      <>
                        {isActive && (
                          <span className="absolute inset-y-2 left-0 w-[3px] rounded-r bg-[#E50914]" />
                        )}
                        <Icon
                          className={`h-4 w-4 shrink-0 ${
                            isActive ? 'text-red-400' : 'text-[#8E92A4] group-hover:text-[#F8FAFC]'
                          }`}
                        />
                        <span className="flex-1">{label}</span>
                        {isActive && <ChevronRight className="h-3.5 w-3.5 text-red-400/80" />}
                      </>
                    )}
                  </NavLink>
                ))}
              </div>
            </div>

            {crossRoleLink && (
              <div>
                <p className="mb-2 px-3 text-[9px] font-bold uppercase tracking-[0.16em] text-[#8E92A4]">
                  Quick Access
                </p>
                <Link
                  to={crossRoleLink.to}
                  onClick={() => setMobileSidebarOpen(false)}
                  className="flex min-h-10 items-center gap-3 rounded-lg px-3 text-xs font-medium text-[#8E92A4] transition hover:bg-white/[0.03] hover:text-[#F8FAFC]"
                >
                  <CrossRoleIcon className="h-4 w-4" />
                  <span>{crossRoleLink.label}</span>
                  <ChevronRight className="ml-auto h-3.5 w-3.5 opacity-50" />
                </Link>
              </div>
            )}
          </nav>
        </div>

        <div className="mt-auto space-y-3 border-t border-white/[0.06] p-4">
          <div className="rounded-xl border border-white/[0.06] bg-[#111115] p-3.5">
            <div className="mb-2 flex items-center gap-2">
              <Activity className="h-3.5 w-3.5 text-red-400" />
              <span className="text-[9px] font-bold uppercase tracking-[0.14em] text-[#8E92A4]">
                {isOperator ? 'Active Context' : 'System Status'}
              </span>
            </div>
            <p className="truncate text-xs font-semibold text-[#F8FAFC]">
              {isOperator ? assignedTheatre : '8/8 Services Online'}
            </p>
            <div className="mt-2 flex items-center gap-1.5">
              <span className="h-1.5 w-1.5 rounded-full bg-[#E50914]" />
              <span className="text-[10px] text-[#8E92A4]">
                {isOperator ? 'Operator workspace active' : 'Platform operational'}
              </span>
            </div>
          </div>

          <Link
            to="/"
            className="flex h-9 items-center gap-2 rounded-lg px-3 text-xs font-medium text-[#8E92A4] transition hover:bg-white/[0.04] hover:text-[#F8FAFC]"
          >
            <ExternalLink className="h-3.5 w-3.5" />
            Customer Storefront
          </Link>
          <button
            type="button"
            onClick={handleLogout}
            className="flex h-9 w-full items-center gap-2 rounded-lg border border-red-500/15 px-3 text-left text-xs font-medium text-red-400 transition hover:border-red-500/35 hover:bg-red-600/10"
          >
            <LogOut className="h-3.5 w-3.5" />
            Sign Out
          </button>
        </div>
      </aside>

      <div className="flex min-h-screen min-w-0 flex-1 flex-col">
        <header className="sticky top-0 z-30 flex h-16 items-center gap-3 border-b border-white/[0.06] bg-[#08080A]/95 px-4 backdrop-blur-xl sm:px-6 lg:px-8">
          <button
            type="button"
            onClick={() => setMobileSidebarOpen(true)}
            className="flex h-9 w-9 shrink-0 items-center justify-center rounded-lg border border-white/[0.08] text-[#8E92A4] transition hover:text-[#F8FAFC] md:hidden"
            aria-label="Open dashboard navigation"
          >
            <Menu className="h-4 w-4" />
          </button>
          <label className="relative flex min-w-0 max-w-[520px] flex-1 items-center">
            <Search className="pointer-events-none absolute left-3.5 h-4 w-4 text-[#8E92A4]" />
            <input
              type="search"
              aria-label="Search dashboard"
              placeholder="Search movies, theatres, shows, or logs..."
              className="h-10 w-full rounded-xl border border-white/[0.08] bg-[#121216] pl-10 pr-4 text-xs text-[#F8FAFC] placeholder:text-[#8E92A4] outline-none transition focus:border-red-500/60 focus:ring-2 focus:ring-red-500/10"
            />
          </label>

          <div className="ml-auto flex shrink-0 items-center gap-2">
            <Link
              to={primaryAction.to}
              className="inline-flex h-9 items-center gap-1.5 rounded-lg bg-[#E50914] px-3 text-xs font-semibold text-white shadow-lg shadow-red-950/30 transition hover:bg-[#EF4444] sm:px-3.5"
            >
              <Plus className="h-3.5 w-3.5" />
              <span className="hidden sm:inline">{primaryAction.label}</span>
            </Link>
            <Link
              to={secondaryAction.to}
              className="hidden h-9 items-center rounded-lg border border-white/[0.08] px-3 text-xs font-medium text-[#8E92A4] transition hover:border-white/[0.14] hover:text-[#F8FAFC] lg:inline-flex"
            >
              {secondaryAction.label}
            </Link>
            <Link
              to={statusLink}
              aria-label={isOperator ? 'Open live occupancy' : 'Open service health'}
              title={isOperator ? 'Live operations' : 'System health'}
              className="flex h-9 w-9 items-center justify-center rounded-lg border border-white/[0.08] text-[#8E92A4] transition hover:border-red-500/30 hover:text-red-400"
            >
              <Activity className="h-4 w-4" />
            </Link>
          </div>
        </header>

        <main className="w-full flex-1 px-4 py-6 sm:px-6 lg:px-8 lg:py-8">
          <Outlet />
        </main>
      </div>
    </div>
  );
}

export default DashboardShell;

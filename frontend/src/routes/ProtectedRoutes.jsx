import { Navigate, Outlet, useLocation } from 'react-router';
import { useAuth } from '../context/useAuth';
import { LoadingState } from '../components/ui/LoadingState';

/**
 * ProtectedRoutes: Verifies user authentication and role-based permissions.
 *
 * @param {Array<string>} allowedRoles - Optional list of required roles (e.g. ['ADMIN'] or ['THEATRE_OPERATOR', 'ADMIN'])
 */
export function ProtectedRoutes({ allowedRoles }) {
  const { isAuthenticated, isLoading, user } = useAuth();
  const location = useLocation();

  if (isLoading) {
    return (
      <div className="w-full min-h-[60vh] flex items-center justify-center bg-[#0B0F17]">
        <LoadingState message="Verifying security credentials..." />
      </div>
    );
  }

  // Not authenticated -> redirect to login preserving intended target
  if (!isAuthenticated) {
    const returnUrl = encodeURIComponent(location.pathname + location.search);
    return <Navigate to={`/login?returnUrl=${returnUrl}`} replace />;
  }

  // Role verification (if allowedRoles specified)
  if (Array.isArray(allowedRoles) && allowedRoles.length > 0) {
    const userRoles = user?.roles || [];
    const hasRole = allowedRoles.some((role) => userRoles.includes(role));

    if (!hasRole) {
      // If user lacks permission, redirect to their respective home
      if (userRoles.includes('ADMIN')) {
        return <Navigate to="/admin/dashboard" replace />;
      }
      if (userRoles.includes('THEATRE_OPERATOR')) {
        return <Navigate to="/operator/dashboard" replace />;
      }
      return <Navigate to="/" replace />;
    }
  }

  return <Outlet />;
}

export default ProtectedRoutes;

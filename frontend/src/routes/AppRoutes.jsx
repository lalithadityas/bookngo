import { Routes, Route, Navigate } from 'react-router';
import { UserLayout } from '../layouts/UserLayout';
import { AdminLayout } from '../layouts/AdminLayout';
import { OperatorLayout } from '../layouts/OperatorLayout';
import { ProtectedRoutes } from './ProtectedRoutes';

// Storefront / Customer Pages
import { HomePage } from '../pages/HomePage';
import { MoviesPage } from '../pages/MoviesPage';
import { MovieDetailPage } from '../pages/MovieDetailPage';
import { ShowDiscoveryPage } from '../pages/ShowDiscoveryPage';
import { SeatSelectionPage } from '../pages/SeatSelectionPage';
import { LoginPage } from '../pages/LoginPage';
import { CheckoutPage } from '../pages/CheckoutPage';
import { PaymentProcessingPage } from '../pages/PaymentProcessingPage';
import { BookingConfirmationPage } from '../pages/BookingConfirmationPage';
import { DigitalTicketPage } from '../pages/DigitalTicketPage';
import { BookingHistoryPage } from '../pages/BookingHistoryPage';
import { BookingDetailPage } from '../pages/BookingDetailPage';
import { PaymentHistoryPage } from '../pages/PaymentHistoryPage';
import { RefundStatusPage } from '../pages/RefundStatusPage';
import { ProfilePage } from '../pages/ProfilePage';
import { NotFoundPage } from '../pages/NotFoundPage';

// Admin Functional Pages
import { AdminDashboardPage } from '../pages/admin/AdminDashboardPage';
import { AdminMoviesPage } from '../pages/admin/AdminMoviesPage';
import { AdminTheatresPage } from '../pages/admin/AdminTheatresPage';
import { AdminServicesPage } from '../pages/admin/AdminServicesPage';

// Operator Functional Pages
import { OperatorDashboardPage } from '../pages/operator/OperatorDashboardPage';
import { OperatorScreensPage } from '../pages/operator/OperatorScreensPage';
import { OperatorSeatLayoutPage } from '../pages/operator/OperatorSeatLayoutPage';
import { OperatorShowsPage } from '../pages/operator/OperatorShowsPage';
import { OperatorPricingPage } from '../pages/operator/OperatorPricingPage';
import { OperatorOccupancyPage } from '../pages/operator/OperatorOccupancyPage';

export function AppRoutes() {
  return (
    <Routes>
      {/* 1. STOREFRONT / USER DOMAIN (Customer Navigation & Booking Flow) */}
      <Route element={<UserLayout />}>
        <Route index element={<HomePage />} />
        <Route path="movies" element={<MoviesPage />} />
        <Route path="movies/:movieId" element={<MovieDetailPage />} />
        <Route path="movies/:movieId/shows" element={<ShowDiscoveryPage />} />

        {/* Seat Selection & Hold */}
        <Route path="shows/:showId/seats" element={<SeatSelectionPage />} />

        {/* Authentication */}
        <Route path="login" element={<LoginPage />} />
        <Route path="profile" element={<ProfilePage />} />

        {/* Checkout, Payment & Tickets */}
        <Route path="checkout/:bookingId" element={<CheckoutPage />} />
        <Route path="checkout/:bookingId/processing" element={<PaymentProcessingPage />} />
        <Route path="confirmation/:bookingId" element={<BookingConfirmationPage />} />
        <Route path="bookings/:bookingId" element={<BookingDetailPage />} />
        <Route path="bookings/:bookingId/ticket" element={<DigitalTicketPage />} />
        <Route path="tickets" element={<Navigate to="/history" replace />} />

        {/* History, Payments & Refunds */}
        <Route path="history" element={<BookingHistoryPage />} />
        <Route path="payments/history" element={<PaymentHistoryPage />} />
        <Route path="refunds" element={<RefundStatusPage />} />

        {/* 404 Fallback */}
        <Route path="*" element={<NotFoundPage />} />
      </Route>

      {/* 2. ROOT ADMIN DOMAIN (Guarded by ProtectedRoutes: ADMIN) */}
      <Route element={<ProtectedRoutes allowedRoles={['ADMIN']} />}>
        <Route path="admin" element={<AdminLayout />}>
          <Route index element={<Navigate to="/admin/dashboard" replace />} />
          <Route path="dashboard" element={<AdminDashboardPage />} />
          <Route path="movies" element={<AdminMoviesPage />} />
          <Route path="theatres" element={<AdminTheatresPage />} />
          <Route path="services" element={<AdminServicesPage />} />
        </Route>
      </Route>

      {/* 3. CINEMA OPERATOR DOMAIN (Guarded by ProtectedRoutes: THEATRE_OPERATOR & ADMIN) */}
      <Route element={<ProtectedRoutes allowedRoles={['THEATRE_OPERATOR', 'ADMIN']} />}>
        <Route path="operator" element={<OperatorLayout />}>
          <Route index element={<Navigate to="/operator/dashboard" replace />} />
          <Route path="dashboard" element={<OperatorDashboardPage />} />
          <Route path="screens" element={<OperatorScreensPage />} />
          <Route path="seat-layout" element={<OperatorSeatLayoutPage />} />
          <Route path="shows" element={<OperatorShowsPage />} />
          <Route path="pricing" element={<OperatorPricingPage />} />
          <Route path="occupancy" element={<OperatorOccupancyPage />} />
        </Route>
      </Route>
    </Routes>
  );
}

export default AppRoutes;

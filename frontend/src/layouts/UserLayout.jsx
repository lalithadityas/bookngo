import { useState } from 'react';
import { Outlet } from 'react-router';
import { Navbar } from '../components/layout/Navbar';
import { Footer } from '../components/layout/Footer';

export function UserLayout() {
  const [selectedCity, setSelectedCity] = useState(() => {
    try {
      return localStorage.getItem('bookngo_selected_city') || 'Vijayawada';
    } catch {
      return 'Vijayawada';
    }
  });

  const handleCityChange = (city) => {
    setSelectedCity(city);
    try {
      localStorage.setItem('bookngo_selected_city', city);
    } catch {
      // ignore
    }
  };

  return (
    <div className="min-h-screen flex flex-col bg-[#060608] text-white selection:bg-red-500 selection:text-white">
      <Navbar selectedCity={selectedCity} onCityChange={handleCityChange} />
      <main className="flex-1 w-full">
        <Outlet context={{ selectedCity }} />
      </main>
      <Footer selectedCity={selectedCity} onCityChange={handleCityChange} />
    </div>
  );
}

export default UserLayout;

import { Server } from 'lucide-react';

const MICROSERVICES = [
  { name: 'API Gateway', port: 8080, desc: 'Edge routing, rate limiting, and CORS resolution', protocol: 'HTTP/REST' },
  { name: 'Eureka Discovery', port: 8761, desc: 'Centralized microservice registry and health heartbeat', protocol: 'EUREKA' },
  { name: 'User Service', port: 8081, desc: 'Customer OTP auth, JWT generation, and operator accounts', protocol: 'HTTP/REST' },
  { name: 'Movie Service', port: 8082, desc: 'Film catalog, genres, metadata, and TMDB integration', protocol: 'HTTP/REST' },
  { name: 'Theatre Service', port: 8083, desc: 'Multiplex entities, auditorium screens, physical seat blueprint', protocol: 'HTTP/REST' },
  { name: 'Show Service', port: 8084, desc: 'Showtimes scheduling, tier pricing, and cancellation policy', protocol: 'HTTP/REST' },
  { name: 'Booking Service', port: 8085, desc: 'Atomic 5-minute seat holds, ticket generation, idempotency', protocol: 'HTTP/REST' },
  { name: 'Payment Service', port: 8086, desc: 'Gateway simulation, reconciliation, and refund tracking', protocol: 'HTTP/REST' },
];

export function AdminServicesPage() {
  return (
    <div className="space-y-6 max-w-7xl mx-auto">
      {/* Header */}
      <div className="border-b border-white/10 pb-5">
        <h1 className="text-2xl font-black text-white tracking-tight flex items-center gap-2.5">
          <Server className="w-6 h-6 text-emerald-400" />
          <span>Microservice Ecosystem Topology</span>
        </h1>
        <p className="text-xs text-zinc-400 mt-1">
          Cluster health monitoring, service discovery status, and internal inter-service communication ports.
        </p>
      </div>

      {/* Services Grid */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        {MICROSERVICES.map((svc) => (
          <div
            key={svc.name}
            className="p-5 rounded-2xl border border-white/10 bg-[#121620] space-y-3 hover:border-white/20 transition flex flex-col justify-between"
          >
            <div className="space-y-2">
              <div className="flex items-center justify-between">
                <span className="font-mono text-xs text-emerald-400 bg-emerald-500/10 border border-emerald-500/20 px-2 py-0.5 rounded font-bold">
                  :{svc.port}
                </span>
                <span className="flex items-center gap-1.5 text-[11px] text-emerald-400 font-semibold">
                  <span className="w-2 h-2 rounded-full bg-emerald-400 animate-pulse" />
                  UP
                </span>
              </div>

              <h3 className="font-bold text-white text-base">{svc.name}</h3>
              <p className="text-xs text-zinc-400 leading-relaxed">{svc.desc}</p>
            </div>

            <div className="pt-3 border-t border-white/10 flex items-center justify-between text-[11px] text-zinc-500">
              <span>Protocol: {svc.protocol}</span>
              <span className="text-zinc-400 font-medium">Port 127.0.0.1</span>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}

export default AdminServicesPage;

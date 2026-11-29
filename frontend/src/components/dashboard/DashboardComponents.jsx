import { useState } from 'react';
import { Link } from 'react-router';
import { ArrowRight, Film } from 'lucide-react';

const PANEL_CLASS =
  'rounded-2xl border border-white/[0.06] bg-[#16161C]';

function DashboardPoster({ src, title, Icon = Film, className = '' }) {
  const [imageFailed, setImageFailed] = useState(false);

  return (
    <div
      className={`relative flex shrink-0 items-center justify-center overflow-hidden rounded-lg bg-[#111115] ${className}`}
    >
      {src && !imageFailed ? (
        <img
          src={src}
          alt={title}
          loading="lazy"
          onError={() => setImageFailed(true)}
          className="h-full w-full object-cover"
        />
      ) : (
        <Icon className="h-6 w-6 text-red-500/70" aria-hidden="true" />
      )}
    </div>
  );
}

export function DashboardPageHeading({ eyebrow, title, description }) {
  return (
    <div className="space-y-2">
      {eyebrow && (
        <p className="text-[10px] font-bold uppercase tracking-[0.18em] text-red-400">
          {eyebrow}
        </p>
      )}
      <h1 className="text-2xl font-semibold tracking-tight text-[#F8FAFC] sm:text-3xl">
        {title}
      </h1>
      {description && (
        <p className="max-w-3xl text-sm leading-relaxed text-[#8E92A4]">
          {description}
        </p>
      )}
    </div>
  );
}

export function DashboardSectionHeading({ title, description, aside }) {
  return (
    <div className="mb-4 flex items-end justify-between gap-4">
      <div>
        <h2 className="text-sm font-semibold tracking-wide text-[#F8FAFC]">{title}</h2>
        {description && (
          <p className="mt-1 text-[11px] text-[#8E92A4]">{description}</p>
        )}
      </div>
      {aside}
    </div>
  );
}

export function DashboardFeatureCard({
  to,
  poster,
  icon: Icon = Film,
  eyebrow,
  title,
  description,
  metric,
  action = 'Manage',
}) {
  return (
    <article
      className={`${PANEL_CLASS} group relative min-h-[190px] overflow-hidden p-4 transition duration-200 hover:border-red-500/30 sm:p-5`}
    >
      {poster && (
        <img
          src={poster}
          alt=""
          aria-hidden="true"
          className="pointer-events-none absolute -right-4 -top-8 h-40 w-40 rounded-full object-cover opacity-[0.12] blur-3xl"
        />
      )}
      <div className="pointer-events-none absolute inset-0 bg-gradient-to-br from-white/[0.025] via-transparent to-red-950/10" />
      <div className="relative flex h-full gap-4">
        <DashboardPoster
          src={poster}
          title={title}
          Icon={Icon}
          className="h-28 w-[74px] self-center rounded-lg border border-white/[0.08] shadow-xl shadow-black/30"
        />
        <div className="flex min-w-0 flex-1 flex-col">
          <p className="text-[9px] font-bold uppercase tracking-[0.16em] text-red-400">
            {eyebrow}
          </p>
          <h3 className="mt-2 line-clamp-2 text-sm font-semibold leading-snug text-[#F8FAFC]">
            {title}
          </h3>
          <p className="mt-1 line-clamp-2 text-[11px] leading-relaxed text-[#8E92A4]">
            {description}
          </p>
          <div className="mt-auto flex items-center justify-between gap-2 pt-3">
            <span className="truncate rounded-md border border-red-500/20 bg-red-600/10 px-2 py-1 text-[10px] font-medium text-red-300">
              {metric}
            </span>
            <Link
              to={to}
              className="inline-flex shrink-0 items-center gap-1 text-[10px] font-semibold text-[#F8FAFC] transition group-hover:text-red-400"
            >
              {action}
              <ArrowRight className="h-3 w-3" />
            </Link>
          </div>
        </div>
      </div>
    </article>
  );
}

export function DashboardMediaTile({
  to,
  poster,
  icon: Icon = Film,
  title,
  subtitle,
  metric,
}) {
  return (
    <Link
      to={to}
      className="group flex min-h-[112px] items-center gap-3 rounded-xl border border-white/[0.05] bg-[#121216] p-3 transition-all hover:border-red-500/40 hover:bg-[#18181E]"
    >
      <DashboardPoster
        src={poster}
        title={title}
        Icon={Icon}
        className="h-20 w-14 rounded-lg border border-white/[0.06]"
      />
      <div className="min-w-0 flex-1">
        <h3 className="line-clamp-2 text-xs font-semibold leading-snug text-[#F8FAFC] transition-colors group-hover:text-red-300">
          {title}
        </h3>
        <p className="mt-1 line-clamp-1 text-[10px] text-[#8E92A4]">{subtitle}</p>
        {metric && (
          <div className="mt-3 flex items-center gap-2">
            <span className="h-1 w-8 overflow-hidden rounded-full bg-white/[0.08]">
              <span className="block h-full w-2/3 rounded-full bg-[#E50914]" />
            </span>
            <span className="truncate text-[9px] font-medium text-red-300">{metric}</span>
          </div>
        )}
      </div>
      <ArrowRight className="h-3.5 w-3.5 shrink-0 text-[#8E92A4] transition group-hover:translate-x-0.5 group-hover:text-red-400" />
    </Link>
  );
}

export function DashboardRankedFeed({ title, description, items }) {
  return (
    <section className={`${PANEL_CLASS} p-4 sm:p-5`}>
      <DashboardSectionHeading title={title} description={description} />
      {items.length > 0 ? (
        <ol>
          {items.slice(0, 7).map((item, index) => (
            <li key={item.id} className="border-t border-white/[0.04] first:border-t-0">
              <Link
                to={item.to}
                className="flex min-h-[48px] items-center gap-3 py-2 transition hover:bg-white/[0.015]"
              >
                <span className="w-6 shrink-0 font-mono text-[11px] font-semibold text-red-400">
                  {String(index + 1).padStart(2, '0')}
                </span>
                <span className="min-w-0 flex-1">
                  <span className="block truncate text-[11px] font-medium text-[#F8FAFC]">
                    {item.title}
                  </span>
                  <span className="mt-0.5 block truncate text-[9px] text-[#8E92A4]">
                    {item.subtitle}
                  </span>
                </span>
                <span className="h-1.5 w-1.5 shrink-0 rounded-full bg-[#E50914]" />
              </Link>
            </li>
          ))}
        </ol>
      ) : (
        <p className="border-t border-white/[0.04] py-5 text-xs text-[#8E92A4]">
          Nothing to report yet.
        </p>
      )}
    </section>
  );
}

export function DashboardQuickLink({ to, icon: Icon, title, description }) {
  return (
    <Link
      to={to}
      className="group flex items-center gap-3 rounded-xl border border-white/[0.06] bg-[#121216] p-4 transition-all hover:border-red-500/35 hover:bg-[#18181E]"
    >
      <span className="flex h-9 w-9 shrink-0 items-center justify-center rounded-lg border border-red-500/20 bg-red-600/10 text-red-400 transition group-hover:bg-red-600/20">
        <Icon className="h-4 w-4" />
      </span>
      <span className="min-w-0 flex-1">
        <span className="block truncate text-xs font-semibold text-[#F8FAFC]">{title}</span>
        <span className="mt-1 block truncate text-[10px] text-[#8E92A4]">{description}</span>
      </span>
      <ArrowRight className="h-3.5 w-3.5 shrink-0 text-[#8E92A4] transition group-hover:translate-x-0.5 group-hover:text-red-400" />
    </Link>
  );
}

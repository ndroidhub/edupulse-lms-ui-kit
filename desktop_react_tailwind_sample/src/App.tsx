import React, { useEffect, useState } from 'react';
import { BrowserRouter, Link, Navigate, Route, Routes, useParams } from 'react-router-dom';
import { DESKTOP_SCREENS } from './data/desktopScreens';
import { DesktopShell } from './components/DesktopShell';
import { ScreenRenderer } from './components/ScreenRenderer';

const GalleryIndex: React.FC<{ isDark: boolean; onToggleTheme: () => void }> = ({ isDark, onToggleTheme }) => (
  <div className="min-h-screen bg-[#F5F6F8] dark:bg-[#0B1120] text-[#0F172A] dark:text-[#F8FAFC] p-8">
    <div className="max-w-6xl mx-auto space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-2xl font-extrabold">EduPulse React + Tailwind Sample (25 Free Desktop Screens)</h1>
          <p className="text-sm text-[#64748B]">NdroidHub Studio • 1440×900 Widescreen</p>
        </div>
        <button onClick={onToggleTheme} className="px-4 py-2 rounded-full bg-[#0F172A] text-white text-xs font-bold">
          {isDark ? 'Light' : 'Dark'} Mode
        </button>
      </div>
      <div className="grid grid-cols-3 gap-4">
        {DESKTOP_SCREENS.map((s) => (
          <Link key={s.id} to={`/preview/${s.id}`} className="rounded-bento bg-white dark:bg-[#131C31] border border-[#E5E7EB] dark:border-[#26334D] p-5">
            <span className="px-2.5 py-1 rounded-full bg-[#D8F8B8] text-[#14532D] text-[11px] font-bold">{s.id} • {s.category}</span>
            <div className="font-bold text-base mt-2">{s.title}</div>
            <div className="text-xs text-[#64748B] mt-1">{s.subtitle}</div>
          </Link>
        ))}
      </div>
    </div>
  </div>
);

const PreviewRoute: React.FC<{ isDark: boolean; onToggleTheme: () => void }> = ({ isDark, onToggleTheme }) => {
  const { id } = useParams<{ id: string }>();
  const screen = DESKTOP_SCREENS.find((s) => s.id === id) ?? DESKTOP_SCREENS[0];
  const effectiveDark = screen.isDarkShowcase ? true : isDark;
  return (
    <div className={effectiveDark ? 'dark' : ''}>
      <DesktopShell screen={screen} isDark={effectiveDark} onToggleTheme={onToggleTheme}>
        <ScreenRenderer screen={screen} />
      </DesktopShell>
    </div>
  );
};

export default function App() {
  const [isDark, setIsDark] = useState(false);
  useEffect(() => { document.documentElement.classList.toggle('dark', isDark); }, [isDark]);
  return (
    <BrowserRouter>
      <Routes>
        <Route path="/" element={<GalleryIndex isDark={isDark} onToggleTheme={() => setIsDark((d) => !d)} />} />
        <Route path="/preview/:id" element={<PreviewRoute isDark={isDark} onToggleTheme={() => setIsDark((d) => !d)} />} />
        <Route path="*" element={<Navigate to="/" replace />} />
      </Routes>
    </BrowserRouter>
  );
}

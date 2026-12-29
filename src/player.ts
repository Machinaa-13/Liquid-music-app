export type Track = {
  id: number;
  title: string;
  artist: string;
  album: string;
  duration: number;
  colors: [string, string];
  initials: string;
};

export type Playlist = {
  id: string;
  name: string;
  description: string;
  trackIds: number[];
  color: string;
};

export const tracks: Track[] = [
  { id: 1, title: "Midnight Glass", artist: "Luna Bay", album: "After Hours", duration: 214, colors: ["#8b5cf6", "#ec4899"], initials: "LB" },
  { id: 2, title: "Slow Motion", artist: "The Wildlines", album: "New Shapes", duration: 187, colors: ["#06b6d4", "#3b82f6"], initials: "TW" },
  { id: 3, title: "Velvet Sky", artist: "Sora James", album: "Lucid", duration: 243, colors: ["#f97316", "#db2777"], initials: "SJ" },
  { id: 4, title: "Night Swim", artist: "Mono Club", album: "Blue Hour", duration: 198, colors: ["#14b8a6", "#6366f1"], initials: "MC" },
  { id: 5, title: "Golden Hour", artist: "Eli Rose", album: "Daydreamer", duration: 226, colors: ["#f59e0b", "#ef4444"], initials: "ER" },
  { id: 6, title: "Parallel Lines", artist: "Nova June", album: "Signal", duration: 205, colors: ["#a855f7", "#6366f1"], initials: "NJ" },
  { id: 7, title: "Soft Focus", artist: "Hidden Coast", album: "Still Life", duration: 232, colors: ["#22c55e", "#0ea5e9"], initials: "HC" },
  { id: 8, title: "Afterglow", artist: "Luna Bay", album: "After Hours", duration: 219, colors: ["#ec4899", "#f97316"], initials: "LB" },
];

export const playlists: Playlist[] = [
  { id: "all", name: "All tracks", description: "Everything in your library, in one place.", trackIds: tracks.map((track) => track.id), color: "#a78bfa" },
  { id: "favorites", name: "Favorites", description: "The songs you keep coming back to.", trackIds: [1, 3, 6, 8], color: "#f472b6" },
  { id: "focus", name: "Focus flow", description: "Low-key electronic music for deep work.", trackIds: [2, 4, 5, 7], color: "#22d3ee" },
  { id: "night", name: "Night drive", description: "Neon-soaked sounds for after dark.", trackIds: [3, 4, 6, 8], color: "#fb923c" },
];

export function formatTime(value: number): string {
  if (!Number.isFinite(value)) return "0:00";
  const seconds = Math.max(0, Math.floor(value));
  const minutes = Math.floor(seconds / 60);
  return `${minutes}:${(seconds % 60).toString().padStart(2, "0")}`;
}

export function matchesQuery(track: Track, query: string): boolean {
  const normalized = query.trim().toLowerCase();
  if (!normalized) return true;
  return [track.title, track.artist, track.album].some((value) => value.toLowerCase().includes(normalized));
}

export function getNextTrackId(
  currentTrackId: number,
  queueIds: number[],
  shuffle = false,
  repeat = false,
  random = Math.random,
): number | null {
  if (queueIds.length === 0) return null;
  if (shuffle && queueIds.length > 1) {
    const candidates = queueIds.filter((id) => id !== currentTrackId);
    const index = Math.min(Math.floor(random() * candidates.length), candidates.length - 1);
    return candidates[index];
  }
  const currentIndex = queueIds.indexOf(currentTrackId);
  if (currentIndex === -1) return queueIds[0];
  if (currentIndex < queueIds.length - 1) return queueIds[currentIndex + 1];
  return repeat ? queueIds[0] : null;
}

export function getPreviousTrackId(currentTrackId: number, queueIds: number[]): number | null {
  const currentIndex = queueIds.indexOf(currentTrackId);
  if (currentIndex <= 0) return null;
  return queueIds[currentIndex - 1];
}

export function toggleId(ids: number[], id: number): number[] {
  return ids.includes(id) ? ids.filter((value) => value !== id) : [...ids, id];
}

import { useCallback, useEffect, useMemo, useState, type CSSProperties, type ReactNode } from "react";
import {
  formatTime,
  getNextTrackId,
  getPreviousTrackId,
  matchesQuery,
  playlists,
  toggleId,
  tracks,
  type Track,
} from "./player";

type IconName =
  | "library"
  | "search"
  | "heart"
  | "plus"
  | "play"
  | "pause"
  | "back"
  | "forward"
  | "shuffle"
  | "repeat"
  | "volume"
  | "queue"
  | "more"
  | "close"
  | "check"
  | "music"
  | "sparkles";

function Icon({ name, size = 18 }: { name: IconName; size?: number }) {
  let content: ReactNode;
  switch (name) {
    case "library":
      content = <><rect x="3" y="3" width="7" height="7" rx="1.5" /><rect x="14" y="3" width="7" height="7" rx="1.5" /><rect x="3" y="14" width="7" height="7" rx="1.5" /><rect x="14" y="14" width="7" height="7" rx="1.5" /></>;
      break;
    case "search":
      content = <><circle cx="11" cy="11" r="7" /><path d="m20 20-4-4" /></>;
      break;
    case "heart":
      content = <path d="M20.8 4.6a5.5 5.5 0 0 0-7.8 0L12 5.7l-1.1-1.1a5.5 5.5 0 0 0-7.8 7.8l1.1 1.1L12 21l7.8-7.5 1.1-1.1a5.5 5.5 0 0 0-.1-7.8Z" />;
      break;
    case "plus":
      content = <><path d="M12 5v14" /><path d="M5 12h14" /></>;
      break;
    case "play":
      content = <path d="m8 5 11 7-11 7Z" fill="currentColor" stroke="none" />;
      break;
    case "pause":
      content = <><rect x="7" y="5" width="3.5" height="14" rx="1" fill="currentColor" stroke="none" /><rect x="13.5" y="5" width="3.5" height="14" rx="1" fill="currentColor" stroke="none" /></>;
      break;
    case "back":
      content = <><path d="M6 5v14" /><path d="m18 6-9 6 9 6Z" fill="currentColor" /></>;
      break;
    case "forward":
      content = <><path d="M18 5v14" /><path d="m6 6 9 6-9 6Z" fill="currentColor" /></>;
      break;
    case "shuffle":
      content = <><path d="M16 3h5v5" /><path d="m4 20 17-17" /><path d="M21 16v5h-5" /><path d="m15 15 6 6" /><path d="m4 4 5 5" /></>;
      break;
    case "repeat":
      content = <><path d="m17 2 4 4-4 4" /><path d="M3 11V9a3 3 0 0 1 3-3h15" /><path d="m7 22-4-4 4-4" /><path d="M21 13v2a3 3 0 0 1-3 3H3" /></>;
      break;
    case "volume":
      content = <><path d="M11 5 6 9H3v6h3l5 4Z" /><path d="M15 9a4 4 0 0 1 0 6" /><path d="M18 6a8 8 0 0 1 0 12" /></>;
      break;
    case "queue":
      content = <><path d="M4 6h11" /><path d="M4 12h11" /><path d="M4 18h7" /><path d="m17 15 4 3-4 3Z" fill="currentColor" /></>;
      break;
    case "more":
      content = <><circle cx="5" cy="12" r="1" fill="currentColor" /><circle cx="12" cy="12" r="1" fill="currentColor" /><circle cx="19" cy="12" r="1" fill="currentColor" /></>;
      break;
    case "close":
      content = <><path d="m6 6 12 12" /><path d="M18 6 6 18" /></>;
      break;
    case "check":
      content = <path d="m5 12 4 4L19 6" />;
      break;
    case "music":
      content = <><path d="M9 18V5l11-2v13" /><circle cx="6" cy="18" r="3" /><circle cx="17" cy="16" r="3" /></>;
      break;
    case "sparkles":
      content = <><path d="m12 3 1.4 4.6L18 9l-4.6 1.4L12 15l-1.4-4.6L6 9l4.6-1.4Z" /><path d="m19 15 .7 2.3L22 18l-2.3.7L19 21l-.7-2.3L16 18l2.3-.7Z" /></>;
      break;
  }
  return <svg width={size} height={size} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">{content}</svg>;
}

function Artwork({ track, large = false }: { track: Track; large?: boolean }) {
  const style = { "--art-from": track.colors[0], "--art-to": track.colors[1] } as CSSProperties;
  return <div className={`artwork${large ? " artwork-large" : ""}`} style={style} aria-hidden="true"><span>{track.initials}</span><i /><i /></div>;
}

function rangeStyle(value: number, max: number): CSSProperties {
  const progress = max > 0 ? Math.min(100, Math.max(0, (value / max) * 100)) : 0;
  return { "--range-progress": `${progress}%` } as CSSProperties;
}

type TrackRowProps = {
  track: Track;
  index: number;
  active: boolean;
  playing: boolean;
  liked: boolean;
  queued: boolean;
  onSelect: () => void;
  onLike: () => void;
  onQueue: () => void;
};

function TrackRow({ track, index, active, playing, liked, queued, onSelect, onLike, onQueue }: TrackRowProps) {
  return (
    <div className={`track-row${active ? " is-active" : ""}`}>
      <button className="track-main" onClick={onSelect} aria-label={`Play ${track.title} by ${track.artist}`}>
        <span className="track-index">{active && playing ? <span className="equalizer"><i /><i /><i /></span> : String(index + 1).padStart(2, "0")}</span>
        <Artwork track={track} />
        <span className="track-copy"><strong>{track.title}</strong><span>{track.artist}</span></span>
      </button>
      <span className="track-album">{track.album}</span>
      <span className="track-duration">{formatTime(track.duration)}</span>
      <div className="track-actions">
        <button className={`icon-button small${liked ? " is-liked" : ""}`} onClick={onLike} aria-label={`${liked ? "Unlike" : "Like"} ${track.title}`} aria-pressed={liked}><Icon name="heart" size={16} /></button>
        <button className="icon-button small" onClick={onQueue} aria-label={queued ? `${track.title} is in queue` : `Add ${track.title} to queue`} disabled={queued}>{queued ? <Icon name="check" size={16} /> : <Icon name="plus" size={16} />}</button>
      </div>
    </div>
  );
}

export default function App() {
  const [currentTrackId, setCurrentTrackId] = useState(tracks[0].id);
  const [queueIds, setQueueIds] = useState<number[]>(tracks.map((track) => track.id));
  const [isPlaying, setIsPlaying] = useState(false);
  const [progress, setProgress] = useState(48);
  const [volume, setVolume] = useState(72);
  const [shuffle, setShuffle] = useState(false);
  const [repeat, setRepeat] = useState(false);
  const [likedIds, setLikedIds] = useState<number[]>([1, 4, 8]);
  const [selectedPlaylistId, setSelectedPlaylistId] = useState("all");
  const [query, setQuery] = useState("");
  const [mobileView, setMobileView] = useState<"library" | "queue">("library");

  const currentTrack = tracks.find((track) => track.id === currentTrackId) ?? tracks[0];
  const selectedPlaylist = playlists.find((playlist) => playlist.id === selectedPlaylistId) ?? playlists[0];
  const visibleTracks = useMemo(
    () => tracks.filter((track) => selectedPlaylist.trackIds.includes(track.id) && matchesQuery(track, query)),
    [selectedPlaylist, query],
  );
  const queueTracks = useMemo(
    () => queueIds.map((id) => tracks.find((track) => track.id === id)).filter((track): track is Track => Boolean(track)),
    [queueIds],
  );

  const playNext = useCallback(() => {
    const nextId = getNextTrackId(currentTrackId, queueIds, shuffle, repeat);
    if (nextId === null) {
      setIsPlaying(false);
      setProgress(0);
      return;
    }
    setCurrentTrackId(nextId);
    setProgress(0);
  }, [currentTrackId, queueIds, repeat, shuffle]);

  useEffect(() => {
    if (!isPlaying) return;
    const timeout = window.setTimeout(() => {
      if (progress + 1 >= currentTrack.duration) playNext();
      else setProgress((value) => value + 1);
    }, 1000);
    return () => window.clearTimeout(timeout);
  }, [currentTrack.duration, isPlaying, playNext, progress]);

  const selectTrack = (id: number) => {
    setCurrentTrackId(id);
    setProgress(0);
    setIsPlaying(true);
    setQueueIds((ids) => ids.includes(id) ? ids : [...ids, id]);
  };

  const playPrevious = () => {
    if (progress > 3) {
      setProgress(0);
      return;
    }
    const previousId = getPreviousTrackId(currentTrackId, queueIds);
    if (previousId !== null) {
      setCurrentTrackId(previousId);
      setProgress(0);
    } else {
      setProgress(0);
    }
  };

  const selectPlaylist = (id: string) => {
    setSelectedPlaylistId(id);
    setQuery("");
    setMobileView("library");
  };

  const heroStyle = { "--hero-from": currentTrack.colors[0], "--hero-to": currentTrack.colors[1] } as CSSProperties;
  const currentLiked = likedIds.includes(currentTrackId);

  return (
    <div className="app-shell">
      <div className="ambient ambient-one" />
      <div className="ambient ambient-two" />
      <main className="window">
        <header className="title-bar">
          <div className="traffic-lights" aria-hidden="true"><i /><i /><i /></div>
          <div className="window-title"><Icon name="music" size={13} /> Liquid Music</div>
          <span className="local-badge">Interactive mock</span>
        </header>

        <div className={`window-body ${mobileView === "queue" ? "show-queue" : "show-library"}`}>
          <aside className="sidebar">
            <div className="brand"><span className="brand-mark"><i /><i /><i /><i /></span><span>liquid<span>.</span></span></div>
            <button className="library-link is-selected" onClick={() => selectPlaylist("all")}><Icon name="library" size={17} /> Library</button>
            <div className="sidebar-section">
              <div className="sidebar-label"><span>Playlists</span><Icon name="plus" size={14} /></div>
              <nav className="playlist-nav" aria-label="Playlists">
                {playlists.map((playlist) => (
                  <button key={playlist.id} className={selectedPlaylistId === playlist.id ? "is-selected" : ""} onClick={() => selectPlaylist(playlist.id)}>
                    <i style={{ background: playlist.color }} />
                    <span>{playlist.name}</span>
                    <small>{playlist.trackIds.length}</small>
                  </button>
                ))}
              </nav>
            </div>
            <div className="sidebar-note"><Icon name="sparkles" size={17} /><p>Made for slow moments<br />and late nights.</p></div>
            <div className="profile"><span className="avatar">M</span><span><strong>My library</strong><small>Saved on this device</small></span><Icon name="more" size={17} /></div>
          </aside>

          <section className="library-panel">
            <header className="library-header">
              <div><p className="eyebrow">Your library</p><h1>{selectedPlaylist.name}</h1><p>{selectedPlaylist.description}</p></div>
              <label className="search-box"><Icon name="search" size={17} /><input value={query} onChange={(event) => setQuery(event.target.value)} placeholder="Search songs, artists..." aria-label="Search songs, artists, and albums" />{query && <button onClick={() => setQuery("")} aria-label="Clear search"><Icon name="close" size={14} /></button>}</label>
            </header>

            <section className="hero-card" style={heroStyle}>
              <div className="hero-copy">
                <span className="featured-pill"><Icon name="sparkles" size={13} /> Featured track</span>
                <h2>{currentTrack.title}</h2>
                <p>{currentTrack.artist} <span>·</span> {currentTrack.album}</p>
                <div className="hero-actions">
                  <button className="primary-button" onClick={() => setIsPlaying((value) => !value)}><Icon name={isPlaying ? "pause" : "play"} size={16} />{isPlaying ? "Pause" : "Listen now"}</button>
                  <button className={`glass-button${currentLiked ? " is-liked" : ""}`} onClick={() => setLikedIds((ids) => toggleId(ids, currentTrackId))} aria-label={`${currentLiked ? "Unlike" : "Like"} ${currentTrack.title}`} aria-pressed={currentLiked}><Icon name="heart" size={18} /></button>
                </div>
              </div>
              <Artwork track={currentTrack} large />
            </section>

            <section className="tracks-section">
              <div className="section-heading"><div><h2>Tracks</h2><span>{visibleTracks.length} songs</span></div>{visibleTracks.length > 0 && <button onClick={() => selectTrack(visibleTracks[0].id)}><Icon name="play" size={13} /> Play all</button>}</div>
              <div className="track-list">
                {visibleTracks.map((track, index) => (
                  <TrackRow
                    key={track.id}
                    track={track}
                    index={index}
                    active={track.id === currentTrackId}
                    playing={isPlaying}
                    liked={likedIds.includes(track.id)}
                    queued={queueIds.includes(track.id)}
                    onSelect={() => selectTrack(track.id)}
                    onLike={() => setLikedIds((ids) => toggleId(ids, track.id))}
                    onQueue={() => setQueueIds((ids) => ids.includes(track.id) ? ids : [...ids, track.id])}
                  />
                ))}
              </div>
              {visibleTracks.length === 0 && <div className="empty-state"><Icon name="search" size={24} /><h3>No matches found</h3><p>Try another song, artist, or album.</p><button onClick={() => setQuery("")}>Clear search</button></div>}
            </section>
          </section>

          <aside className="queue-panel">
            <div className="queue-heading"><div><p className="eyebrow">Play next</p><h2>Queue</h2></div><button onClick={() => setQueueIds((ids) => ids.filter((id) => id === currentTrackId))} disabled={queueTracks.length <= 1}>Clear</button></div>
            <div className="queue-list">
              {queueTracks.map((track) => {
                const active = track.id === currentTrackId;
                return (
                  <div className={`queue-item${active ? " is-active" : ""}`} key={track.id}>
                    <button className="queue-track" onClick={() => selectTrack(track.id)} aria-label={`Play ${track.title}`}><Artwork track={track} /><span><strong>{track.title}</strong><small>{active && isPlaying ? "Now playing" : track.artist}</small></span></button>
                    <button className="queue-remove" onClick={() => setQueueIds((ids) => ids.filter((id) => id !== track.id))} disabled={active} aria-label={active ? `${track.title} is currently playing` : `Remove ${track.title} from queue`}>{active ? <span className="playing-dot" /> : <Icon name="close" size={13} />}</button>
                  </div>
                );
              })}
            </div>
            <div className="queue-footer"><span className="queue-footer-icon"><Icon name="queue" size={18} /></span><p><strong>{Math.max(0, queueTracks.length - 1)} tracks up next</strong><small>{formatTime(queueTracks.filter((track) => track.id !== currentTrackId).reduce((total, track) => total + track.duration, 0))} of listening</small></p></div>
          </aside>
        </div>

        <nav className="mobile-nav" aria-label="Mobile navigation">
          <button className={mobileView === "library" ? "is-selected" : ""} onClick={() => setMobileView("library")}><Icon name="library" size={18} /> Library</button>
          <button className={mobileView === "queue" ? "is-selected" : ""} onClick={() => setMobileView("queue")}><Icon name="queue" size={18} /> Queue</button>
        </nav>

        <footer className="player-bar">
          <div className="now-playing"><Artwork track={currentTrack} /><span><strong>{currentTrack.title}</strong><small>{currentTrack.artist}</small></span><button className={`icon-button small${currentLiked ? " is-liked" : ""}`} onClick={() => setLikedIds((ids) => toggleId(ids, currentTrackId))} aria-label={`${currentLiked ? "Unlike" : "Like"} current track`} aria-pressed={currentLiked}><Icon name="heart" size={16} /></button></div>
          <div className="player-center">
            <div className="player-buttons">
              <button className={`icon-button optional-control${shuffle ? " is-selected" : ""}`} onClick={() => setShuffle((value) => !value)} aria-label="Toggle shuffle" aria-pressed={shuffle}><Icon name="shuffle" size={16} /></button>
              <button className="icon-button" onClick={playPrevious} aria-label="Previous track"><Icon name="back" size={18} /></button>
              <button className="play-button" onClick={() => setIsPlaying((value) => !value)} aria-label={isPlaying ? "Pause" : "Play"}>{isPlaying ? <Icon name="pause" size={19} /> : <Icon name="play" size={19} />}</button>
              <button className="icon-button" onClick={playNext} aria-label="Next track"><Icon name="forward" size={18} /></button>
              <button className={`icon-button optional-control${repeat ? " is-selected" : ""}`} onClick={() => setRepeat((value) => !value)} aria-label="Toggle repeat" aria-pressed={repeat}><Icon name="repeat" size={16} /></button>
            </div>
            <div className="timeline"><span>{formatTime(progress)}</span><input type="range" min="0" max={currentTrack.duration} value={Math.min(progress, currentTrack.duration)} onChange={(event) => setProgress(Number(event.target.value))} style={rangeStyle(progress, currentTrack.duration)} aria-label="Seek through current track" /><span>{formatTime(currentTrack.duration)}</span></div>
          </div>
          <div className="volume-control"><Icon name="volume" size={17} /><input type="range" min="0" max="100" value={volume} onChange={(event) => setVolume(Number(event.target.value))} style={rangeStyle(volume, 100)} aria-label="Volume" /><span>{volume}%</span></div>
        </footer>
      </main>
    </div>
  );
}

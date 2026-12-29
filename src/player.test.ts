import { describe, expect, it } from "vitest";
import { formatTime, getNextTrackId, getPreviousTrackId, matchesQuery, toggleId, tracks } from "./player";

describe("player utilities", () => {
  it("formats track times", () => {
    expect(formatTime(0)).toBe("0:00");
    expect(formatTime(65.9)).toBe("1:05");
    expect(formatTime(614)).toBe("10:14");
  });

  it("handles invalid and negative times", () => {
    expect(formatTime(Number.NaN)).toBe("0:00");
    expect(formatTime(-10)).toBe("0:00");
  });

  it("matches titles, artists, and albums without case sensitivity", () => {
    expect(matchesQuery(tracks[0], "midnight")).toBe(true);
    expect(matchesQuery(tracks[0], "LUNA")).toBe(true);
    expect(matchesQuery(tracks[0], "after hours")).toBe(true);
    expect(matchesQuery(tracks[0], "missing")).toBe(false);
    expect(matchesQuery(tracks[0], " ")).toBe(true);
  });

  it("advances sequentially and wraps when repeat is enabled", () => {
    expect(getNextTrackId(1, [1, 2, 3])).toBe(2);
    expect(getNextTrackId(3, [1, 2, 3], false, true)).toBe(1);
  });

  it("stops at the end of a non-repeating queue", () => {
    expect(getNextTrackId(3, [1, 2, 3])).toBeNull();
    expect(getNextTrackId(1, [])).toBeNull();
  });

  it("shuffles without selecting the current track", () => {
    expect(getNextTrackId(1, [1, 2, 3], true, false, () => 0)).toBe(2);
    expect(getNextTrackId(1, [1, 2, 3], true, false, () => 0.99)).toBe(3);
  });

  it("finds the previous track", () => {
    expect(getPreviousTrackId(3, [1, 2, 3])).toBe(2);
    expect(getPreviousTrackId(1, [1, 2, 3])).toBeNull();
  });

  it("toggles ids in a collection", () => {
    expect(toggleId([1, 2], 2)).toEqual([1]);
    expect(toggleId([1, 2], 3)).toEqual([1, 2, 3]);
  });
});

import Foundation
import SwiftUI

struct Track: Identifiable {
    let id: Int
    let title: String
    let artist: String
    let album: String
    let duration: TimeInterval
    let colors: [Color]
    let symbolName: String
}

struct Playlist: Identifiable {
    let id: Int
    let title: String
    let subtitle: String
    let trackIDs: [Int]
    let colors: [Color]
    let symbolName: String
}

enum AppTab: String, CaseIterable, Identifiable {
    case forYou
    case browse
    case library
    case search

    var id: String { rawValue }

    var title: String {
        switch self {
        case .forYou: "For You"
        case .browse: "Browse"
        case .library: "Library"
        case .search: "Search"
        }
    }

    var symbolName: String {
        switch self {
        case .forYou: "sparkles"
        case .browse: "square.grid.2x2"
        case .library: "music.note.list"
        case .search: "magnifyingglass"
        }
    }

    var selectedSymbolName: String {
        switch self {
        case .forYou: "sparkles"
        case .browse: "square.grid.2x2.fill"
        case .library: "music.note.list"
        case .search: "magnifyingglass"
        }
    }
}

enum PlayerLogic {
    static func formattedTime(_ interval: TimeInterval) -> String {
        guard interval.isFinite else { return "0:00" }
        let totalSeconds = Int(max(0, interval).rounded(.down))
        return String(format: "%d:%02d", totalSeconds / 60, totalSeconds % 60)
    }

    static func nextTrack(currentID: Int, queue: [Track], repeats: Bool = false) -> Track? {
        guard !queue.isEmpty else { return nil }
        guard let index = queue.firstIndex(where: { $0.id == currentID }) else {
            return queue[0]
        }
        if index + 1 < queue.count {
            return queue[index + 1]
        }
        return repeats ? queue[0] : nil
    }

    static func previousTrack(currentID: Int, queue: [Track]) -> Track? {
        guard let index = queue.firstIndex(where: { $0.id == currentID }), index > 0 else {
            return nil
        }
        return queue[index - 1]
    }

    static func filteredTracks(_ tracks: [Track], query: String) -> [Track] {
        let trimmedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedQuery.isEmpty else { return tracks }
        return tracks.filter { track in
            [track.title, track.artist, track.album].contains { value in
                value.localizedCaseInsensitiveContains(trimmedQuery)
            }
        }
    }
}

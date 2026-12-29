import SwiftUI

enum SampleData {
    static let tracks: [Track] = [
        Track(id: 1, title: "Midnight Glass", artist: "Luna Bay", album: "After Hours", duration: 214, colors: [.purple, .pink], symbolName: "moon.stars.fill"),
        Track(id: 2, title: "Slow Motion", artist: "The Wildlines", album: "New Shapes", duration: 187, colors: [.cyan, .blue], symbolName: "waveform"),
        Track(id: 3, title: "Velvet Sky", artist: "Sora James", album: "Lucid", duration: 243, colors: [.orange, .pink], symbolName: "sun.max.fill"),
        Track(id: 4, title: "Night Swim", artist: "Mono Club", album: "Blue Hour", duration: 198, colors: [.teal, .indigo], symbolName: "water.waves"),
        Track(id: 5, title: "Golden Hour", artist: "Eli Rose", album: "Daydreamer", duration: 226, colors: [.yellow, .orange], symbolName: "sunrise.fill"),
        Track(id: 6, title: "Parallel Lines", artist: "Nova June", album: "Signal", duration: 205, colors: [.purple, .indigo], symbolName: "sparkles"),
        Track(id: 7, title: "Soft Focus", artist: "Hidden Coast", album: "Still Life", duration: 232, colors: [.green, .cyan], symbolName: "leaf.fill"),
        Track(id: 8, title: "Afterglow", artist: "Luna Bay", album: "After Hours", duration: 219, colors: [.pink, .orange], symbolName: "sunset.fill")
    ]

    static let playlists: [Playlist] = [
        Playlist(id: 1, title: "After Hours", subtitle: "Electronic soul after dark", trackIDs: [1, 4, 6, 8], colors: [.indigo, .purple, .pink], symbolName: "moon.stars.fill"),
        Playlist(id: 2, title: "Morning Light", subtitle: "A softer start to your day", trackIDs: [2, 5, 7], colors: [.cyan, .yellow, .orange], symbolName: "sunrise.fill"),
        Playlist(id: 3, title: "Deep Focus", subtitle: "Instrumentals for clear thinking", trackIDs: [2, 4, 6, 7], colors: [.teal, .blue, .indigo], symbolName: "brain.head.profile"),
        Playlist(id: 4, title: "Weekend Drive", subtitle: "Windows down, volume up", trackIDs: [3, 5, 8], colors: [.orange, .pink, .purple], symbolName: "car.fill")
    ]

    static var featuredTrack: Track { tracks[0] }

    static func firstTrack(for playlist: Playlist) -> Track? {
        guard let firstID = playlist.trackIDs.first else { return nil }
        return tracks.first { $0.id == firstID }
    }
}

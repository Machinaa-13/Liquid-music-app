import Combine
import Foundation
import SwiftUI

@MainActor
final class PlayerStore: ObservableObject {
    @Published private(set) var currentTrack: Track
    @Published private(set) var queue: [Track]
    @Published private(set) var progress: TimeInterval = 42
    @Published private(set) var isPlaying = false
    @Published private(set) var likedTrackIDs: Set<Int> = [1, 4, 8]
    @Published var selectedTab: AppTab = .forYou
    @Published var repeats = false

    private var playbackSubscription: AnyCancellable?

    init(tracks: [Track] = SampleData.tracks) {
        precondition(!tracks.isEmpty, "PlayerStore requires at least one track")
        queue = tracks
        currentTrack = tracks[0]
    }

    func togglePlayback() {
        isPlaying.toggle()
        if isPlaying {
            startPlaybackTimer()
        } else {
            playbackSubscription?.cancel()
        }
    }

    func select(_ track: Track, autoplay: Bool = true) {
        currentTrack = track
        progress = 0
        if !queue.contains(where: { $0.id == track.id }) {
            queue.append(track)
        }
        if autoplay && !isPlaying {
            togglePlayback()
        }
    }

    func next() {
        guard let nextTrack = PlayerLogic.nextTrack(
            currentID: currentTrack.id,
            queue: queue,
            repeats: repeats
        ) else {
            isPlaying = false
            progress = 0
            playbackSubscription?.cancel()
            return
        }
        currentTrack = nextTrack
        progress = 0
    }

    func previous() {
        if progress > 3 {
            progress = 0
            return
        }
        guard let previousTrack = PlayerLogic.previousTrack(
            currentID: currentTrack.id,
            queue: queue
        ) else {
            progress = 0
            return
        }
        currentTrack = previousTrack
        progress = 0
    }

    func seek(to value: TimeInterval) {
        progress = min(max(0, value), currentTrack.duration)
    }

    func toggleRepeat() {
        repeats.toggle()
    }

    func toggleLike(_ track: Track) {
        if likedTrackIDs.contains(track.id) {
            likedTrackIDs.remove(track.id)
        } else {
            likedTrackIDs.insert(track.id)
        }
    }

    func isLiked(_ track: Track) -> Bool {
        likedTrackIDs.contains(track.id)
    }

    private func startPlaybackTimer() {
        playbackSubscription?.cancel()
        playbackSubscription = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                Task { @MainActor in
                    self?.advanceSecond()
                }
            }
    }

    private func advanceSecond() {
        guard isPlaying else { return }
        if progress + 1 >= currentTrack.duration {
            next()
        } else {
            progress += 1
        }
    }
}

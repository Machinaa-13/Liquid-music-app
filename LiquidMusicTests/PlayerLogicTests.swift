import XCTest
@testable import LiquidMusic

final class PlayerLogicTests: XCTestCase {
    private let queue = SampleData.tracks

    func testFormattedTime() {
        XCTAssertEqual(PlayerLogic.formattedTime(0), "0:00")
        XCTAssertEqual(PlayerLogic.formattedTime(65.9), "1:05")
        XCTAssertEqual(PlayerLogic.formattedTime(614), "10:14")
        XCTAssertEqual(PlayerLogic.formattedTime(-10), "0:00")
        XCTAssertEqual(PlayerLogic.formattedTime(.infinity), "0:00")
    }

    func testNextTrackAdvancesThroughQueue() {
        XCTAssertEqual(PlayerLogic.nextTrack(currentID: 1, queue: queue)?.id, 2)
        XCTAssertEqual(PlayerLogic.nextTrack(currentID: 2, queue: queue)?.id, 3)
    }

    func testNextTrackStopsAtEndWithoutRepeat() {
        XCTAssertNil(PlayerLogic.nextTrack(currentID: queue[queue.count - 1].id, queue: queue))
        XCTAssertNil(PlayerLogic.nextTrack(currentID: 1, queue: []))
    }

    func testNextTrackWrapsWithRepeat() {
        let lastID = queue[queue.count - 1].id
        XCTAssertEqual(PlayerLogic.nextTrack(currentID: lastID, queue: queue, repeats: true)?.id, 1)
    }

    func testPreviousTrack() {
        XCTAssertEqual(PlayerLogic.previousTrack(currentID: 3, queue: queue)?.id, 2)
        XCTAssertNil(PlayerLogic.previousTrack(currentID: 1, queue: queue))
    }

    func testFilteredTracksMatchesTitleArtistAndAlbum() {
        XCTAssertEqual(PlayerLogic.filteredTracks(queue, query: "midnight").first?.id, 1)
        XCTAssertEqual(PlayerLogic.filteredTracks(queue, query: "LUNA").count, 2)
        XCTAssertEqual(PlayerLogic.filteredTracks(queue, query: "after hours").count, 2)
        XCTAssertTrue(PlayerLogic.filteredTracks(queue, query: "missing").isEmpty)
        XCTAssertEqual(PlayerLogic.filteredTracks(queue, query: " ").count, queue.count)
    }
}

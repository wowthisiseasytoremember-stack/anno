// Built by the manual native CI job. Exercise the app models, not a second
// implementation of its date or decoding logic.
import Foundation

@main
enum NativeDayChecks {
    @MainActor
    static func main() throws {
        let url = URL(fileURLWithPath: CommandLine.arguments[1])
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        let fixture = try decoder.decode(AnnoFixture.self, from: Data(contentsOf: url))
        for entry in fixture.entries where entry.artwork.status != "cleared" {
            precondition(entry.artwork.approvedImageURL == nil)
        }
        func image(_ status: String, _ url: String) -> URL? {
            ArtworkCandidate(title: "Test", maker: "", dateLabel: "", sourceUrl: url, status: status)
                .approvedImageURL
        }
        precondition(image("placeholder_only", "https://example.org/image.jpg") == nil)
        precondition(image("unknown", "https://example.org/image.jpg") == nil)
        precondition(image("cleared", "http://example.org/image.jpg") == nil)
        precondition(image("cleared", "https://example.org/catalog") == nil)
        precondition(image("cleared", "https://example.org/image.jpg") != nil)
        let la = TimeZone(identifier: "America/Los_Angeles")!
        let saigon = TimeZone(identifier: "Asia/Ho_Chi_Minh")!
        let iso = ISO8601DateFormatter()
        let evening = iso.date(from: "2026-12-14T03:30:00Z")!
        let midnight = iso.date(from: "2026-12-14T08:00:00Z")!
        let key = DevotionalDay.key(at: evening, timeZone: la)
        precondition(key == "2026-12-13")
        precondition(DevotionalDay.key(at: evening, timeZone: saigon) == "2026-12-14")
        precondition(DevotionalDay.label(key, language: .english) == "December 13, 2026")
        precondition(DevotionalDay.label(key, language: .vietnamese) == "13 tháng 12, 2026")
        let store = FixtureStore(fixture: fixture, todayKey: key)
        precondition(store.selectedEntry.date == key && store.weekEntries.count == 7)
        store.refreshDay(at: midnight, timeZone: la)
        precondition(store.selectedEntry.date == "2026-12-14")
        precondition(!store.selectedEntry.hasVietnameseReading)
        precondition(store.alternateVietnameseReading?.date == "2026-12-13")
        precondition(store.selectedEntry.date == "2026-12-14")
        for entry in fixture.entries {
            store.select(entry)
            if entry.hasVietnameseReading {
                precondition(store.alternateVietnameseReading == nil)
            } else {
                guard let option = store.alternateVietnameseReading else {
                    preconditionFailure("Missing dated alternative for \(entry.date)")
                }
                precondition(option.date != entry.date && option.hasVietnameseReading)
                precondition(store.selectedEntry.id == entry.id)
            }
        }
        let count = fixture.entries.filter(\.hasVietnameseReading).count
        print("Vietnamese text distinct from English on \(count) dates; explicit alternative tested on \(fixture.entries.count - count)")
        store.select(fixture.entries[0])
        store.refreshDay(at: evening, timeZone: la)
        precondition(store.selectedEntry == fixture.entries[0])
        precondition(store.todayEntry?.date == key)
        precondition(store.weekEntries.count == 4)
        let archive = FixtureStore(fixture: fixture, todayKey: "2027-01-01")
        precondition(archive.todayEntry == nil && archive.selectedEntry.date == "2026-12-31")
        let before = FixtureStore(fixture: fixture, todayKey: "2026-01-01")
        precondition(before.todayEntry == nil && before.selectedEntry.date == "2026-07-03")
        let dstWeek = DevotionalDay.week(around: "2026-11-01")
        precondition(dstWeek.count == 7 && dstWeek.contains("2026-10-29") && dstWeek.contains("2026-11-04"))
        print("PASS: \(fixture.entries.count) entries decoded, artwork gates, LA/Ho Chi Minh, midnight, selection, DST and archive bounds")
    }
}

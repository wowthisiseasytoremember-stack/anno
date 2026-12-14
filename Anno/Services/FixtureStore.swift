import Combine
import Foundation

@MainActor
final class FixtureStore: ObservableObject {
    @Published private(set) var selectedEntryID: AnnoEntry.ID
    @Published private(set) var todayKey: String

    let fixture: AnnoFixture
    var allEntries: [AnnoEntry] { fixture.entries }

    var weekEntries: [AnnoEntry] {
        let dates = DevotionalDay.week(around: selectedEntry.date)
        return allEntries.filter { dates.contains($0.date) }
    }

    var selectedEntry: AnnoEntry {
        allEntries.first { $0.id == selectedEntryID } ?? allEntries[0]
    }

    var todayEntry: AnnoEntry? {
        allEntries.first { $0.date == todayKey && $0.primary.type != "error" }
    }

    // Offer a different, explicitly dated entry; never silently substitute a day.
    var alternateVietnameseReading: AnnoEntry? {
        let current = selectedEntry
        guard current.primary.type != "error", !current.hasVietnameseReading else { return nil }
        let candidates = allEntries.filter { $0.primary.type != "error" && $0.hasVietnameseReading }
        return candidates.filter { $0.date < current.date }.max { $0.date < $1.date }
            ?? candidates.filter { $0.date > current.date }.min { $0.date < $1.date }
    }

    init(fixture: AnnoFixture, todayKey: String = DevotionalDay.key(at: Date())) {
        precondition(!fixture.entries.isEmpty, "FixtureStore requires at least one entry")
        self.fixture = fixture
        self.todayKey = todayKey
        // An archive boundary must never masquerade as today's entry.
        let mostRecent = fixture.entries.filter { $0.date <= todayKey }.max { $0.date < $1.date }
        self.selectedEntryID = (mostRecent ?? fixture.entries[0]).id
    }

    func refreshDay(at now: Date = Date(), timeZone: TimeZone = .current) {
        let key = DevotionalDay.key(at: now, timeZone: timeZone)
        guard todayKey != key else { return }
        let followingToday = selectedEntry.date == todayKey
        todayKey = key
        if followingToday, let todayEntry { select(todayEntry) }
    }

    func select(_ entry: AnnoEntry) {
        selectedEntryID = entry.id
    }

    static func loadBundledOrFallback() -> FixtureStore {
        do {
            return try loadBundled()
        } catch {
            assertionFailure("Failed to load canonical Anno fixture: \(error)")
            return .contentUnavailable
        }
    }

    static func loadBundled(bundle: Bundle = .main) throws -> FixtureStore {
        let fixture: AnnoFixture = try decodeResource(
            "anno_unified_2026",
            extension: "json",
            bundle: bundle
        )
        guard !fixture.entries.isEmpty else {
            throw FixtureError.emptyResource("anno_unified_2026.json")
        }

        return FixtureStore(fixture: fixture)
    }

    private static func decodeResource<T: Decodable>(
        _ name: String,
        extension fileExtension: String,
        bundle: Bundle
    ) throws -> T {
        guard let url = bundle.url(forResource: name, withExtension: fileExtension) else {
            throw FixtureError.missingResource(name)
        }

        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(T.self, from: data)
    }
}

enum FixtureError: LocalizedError {
    case missingResource(String)
    case emptyResource(String)

    var errorDescription: String? {
        switch self {
        case .missingResource(let name):
            return "Missing bundled fixture resource: \(name)"
        case .emptyResource(let name):
            return "Bundled fixture contains no entries: \(name)"
        }
    }
}

extension FixtureStore {
    static let contentUnavailable: FixtureStore = {
        let entry = AnnoEntry(
            id: "anno-content-unavailable",
            date: "2026-10-03",
            weekday: "Saturday",
            mockPriority: "error_fallback",
            liturgical: LiturgicalInfo(
                rank: "Unavailable",
                color: "gold",
                titleEn: "Content unavailable",
                titleVi: "Nội dung không khả dụng"
            ),
            calendars: CalendarConversions(
                julian: "—",
                hebrew: "—",
                islamicUmmAlQura: "—",
                coptic: "—",
                ethiopian: "—"
            ),
            primary: PrimaryContent(
                type: "error",
                titleEn: "Anno content could not be loaded",
                titleVi: "Không thể tải nội dung Anno",
                summaryEn: "The bundled devotional data is unavailable. This is an app-data error, not a devotional entry.",
                summaryVi: "Dữ liệu nội dung đi kèm không khả dụng. Đây là lỗi dữ liệu ứng dụng, không phải nội dung suy niệm.",
                confidence: .contextual,
                confidenceNoteEn: "No devotional claim is being shown.",
                confidenceNoteVi: "Không hiển thị tuyên bố nội dung suy niệm."
            ),
            place: nil,
            artwork: ArtworkCandidate(
                title: "Content unavailable",
                maker: "Anno",
                dateLabel: "",
                sourceUrl: "",
                status: "unavailable"
            ),
            sources: [],
            appHooks: AppHooks(
                heroLineEn: "Content failed closed instead of substituting preview data.",
                heroLineVi: "Ứng dụng dừng an toàn thay vì thay thế bằng dữ liệu xem trước.",
                prayerPromptEn: "Reopen the app after the content bundle is repaired.",
                prayerPromptVi: "Mở lại ứng dụng sau khi gói nội dung được sửa."
            )
        )

        return FixtureStore(
            fixture: AnnoFixture(
                schemaVersion: "anno.error.v1",
                generatedOn: "2026-10-03",
                entries: [entry]
            )
        )
    }()

    static let preview: FixtureStore = {
        let entry = AnnoEntry(
            id: "anno-2026-07-03-thomas",
            date: "2026-07-03",
            weekday: "Friday",
            mockPriority: "preview",
            liturgical: LiturgicalInfo(rank: "Feast", color: "red", titleEn: "Saint Thomas, Apostle", titleVi: "Thánh Tôma, Tông đồ"),
            calendars: CalendarConversions(julian: "2026-06-20", hebrew: "18 Tamuz 5786", islamicUmmAlQura: "18 Muharram 1448 AH", coptic: "26 Paoni 1742", ethiopian: "26 Sene 2018"),
            primary: PrimaryContent(
                type: "saint",
                titleEn: "Saint Thomas the Apostle",
                titleVi: "Thánh Tôma Tông đồ",
                summaryEn: "Preview content for SwiftUI development.",
                summaryVi: "Nội dung xem trước cho quá trình phát triển SwiftUI.",
                confidence: .confirmed,
                confidenceNoteEn: "Preview only.",
                confidenceNoteVi: "Chỉ dùng để xem trước."
            ),
            place: nil,
            artwork: ArtworkCandidate(
                title: "The Incredulity of Saint Thomas",
                maker: "Caravaggio",
                dateLabel: "c. 1601–1602",
                sourceUrl: "https://en.wikipedia.org/wiki/The_Incredulity_of_Saint_Thomas_(Caravaggio)",
                status: "preview"
            ),
            sources: [],
            appHooks: AppHooks(
                heroLineEn: "SwiftUI preview content.",
                heroLineVi: "Nội dung xem trước SwiftUI.",
                prayerPromptEn: "Preview.",
                prayerPromptVi: "Xem trước."
            )
        )

        return FixtureStore(
            fixture: AnnoFixture(schemaVersion: "anno.preview.v1", generatedOn: "2026-07-03", entries: [entry])
        )
    }()
}

// The normalized fixture can contain English copies in nonempty Vietnamese slots.
// A distinct text is an availability signal, not editorial or pastoral approval.
extension AnnoEntry {
    var hasVietnameseReading: Bool {
        let fields = [(primary.titleVi, primary.titleEn), (primary.summaryVi, primary.summaryEn),
                      (primary.bodyVi, primary.bodyEn), (appHooks.prayerPromptVi, appHooks.prayerPromptEn)]
        return fields.allSatisfy { pair in
            let vi = pair.0.trimmingCharacters(in: .whitespacesAndNewlines)
            return !vi.isEmpty && vi != pair.1.trimmingCharacters(in: .whitespacesAndNewlines)
        }
    }
}

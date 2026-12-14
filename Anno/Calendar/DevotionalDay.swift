import Foundation

/// A devotional is keyed by a civil date. A local evening is still today;
/// a date-only label isn't an instant to convert to another time zone.
enum DevotionalDay {
    static func key(at now: Date, timeZone: TimeZone = .current) -> String {
        let local = formatter(locale: "en_US_POSIX", format: "yyyy-MM-dd")
        local.timeZone = timeZone
        return local.string(from: now)
    }

    private static func formatter(locale: String, format: String) -> DateFormatter {
        let result = DateFormatter()
        result.locale = Locale(identifier: locale)
        result.calendar = Calendar(identifier: .gregorian)
        result.timeZone = TimeZone(secondsFromGMT: 0)
        result.dateFormat = format
        return result
    }

    private static let parser = formatter(locale: "en_US_POSIX", format: "yyyy-MM-dd")
    private static let english = formatter(locale: "en_US", format: "MMMM d, yyyy")
    private static let vietnamese = formatter(locale: "vi_VN", format: "d 'tháng' M, yyyy")

    static func label(_ key: String, language: LanguageMode) -> String {
        guard let date = parser.date(from: key) else { return key }
        return (language == .english ? english : vietnamese).string(from: date)
    }

    static func week(around key: String) -> Set<String> {
        guard let date = parser.date(from: key) else { return [key] }
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = parser.timeZone
        return Set((-3...3).compactMap { offset in
            calendar.date(byAdding: .day, value: offset, to: date).map(parser.string(from:))
        })
    }
}

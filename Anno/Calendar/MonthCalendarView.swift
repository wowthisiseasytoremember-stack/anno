import SwiftUI
import Foundation

// MARK: - MonthCalendarView

struct MonthCalendarView: View {
    let entries: [AnnoEntry]
    let language: LanguageMode
    let onSelectEntry: (AnnoEntry) -> Void

    enum CalendarPresentationMode: String, CaseIterable, Identifiable {
        case monthGrid = "Grid"
        case tactileWheel = "Wheel"

        var id: String { rawValue }
    }

    @State private var displayedMonth: Date
    @State private var selectedDate: Date
    @State private var presentationMode: CalendarPresentationMode = .monthGrid
    @Environment(\.dynamicTypeSize) private var textSize
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    // MARK: Init

    init(entries: [AnnoEntry], language: LanguageMode, initialDate: Date? = nil, onSelectEntry: @escaping (AnnoEntry) -> Void) {
        self.entries = entries
        self.language = language
        self.onSelectEntry = onSelectEntry

        let today = initialDate ?? Date()
        let cal = Self.makeCalendar()
        let comps = cal.dateComponents([.year, .month], from: today)
        let startOfThisMonth = cal.date(from: comps) ?? today

        _displayedMonth = State(initialValue: startOfThisMonth)
        _selectedDate  = State(initialValue: today)
    }

    // MARK: Calendar / Formatters

    private static func makeCalendar() -> Calendar {
        var cal = Calendar(identifier: .gregorian)
        cal.firstWeekday = 1 // Sunday
        return cal
    }

    private var calendar: Calendar { Self.makeCalendar() }

    private var isoFormatter: DateFormatter {
        let f = DateFormatter()
        f.calendar = Calendar(identifier: .gregorian)
        f.locale = Locale(identifier: "en_US_POSIX")
        f.timeZone = .current
        f.dateFormat = "yyyy-MM-dd"
        return f
    }

    private var monthYearFormatter: DateFormatter {
        let f = DateFormatter()
        f.locale = Locale(identifier: language == .vietnamese ? "vi_VN" : "en_US")
        f.calendar = calendar
        f.dateFormat = "MMMM yyyy"
        return f
    }

    private var fullDateFormatter: DateFormatter {
        let f = DateFormatter()
        f.locale = Locale(identifier: language == .vietnamese ? "vi_VN" : "en_US")
        f.calendar = calendar
        f.dateStyle = .full
        return f
    }

    // MARK: Derived Data

    private var navigationTitle: String {
        language == .english ? "Calendar" : "Lịch"
    }

    private var entriesByDate: [String: [AnnoEntry]] {
        Dictionary(grouping: entries, by: { $0.date })
    }

    private var selectedDateKey: String {
        isoFormatter.string(from: selectedDate)
    }

    private var selectedDayEntries: [AnnoEntry] {
        entriesByDate[selectedDateKey] ?? []
    }

    private var selectedSacredIntensity: SacredIntensity {
        guard let first = selectedDayEntries.first else { return .ordinary }
        return SacredIntensity.from(rank: first.liturgical.rank)
    }

    private var startOfDisplayedMonth: Date {
        let comps = calendar.dateComponents([.year, .month], from: displayedMonth)
        return calendar.date(from: comps) ?? displayedMonth
    }

    private var dayCells: [Date?] {
        let first = startOfDisplayedMonth
        let count = calendar.range(of: .day, in: .month, for: first)?.count ?? 0
        let weekdayOfFirst = calendar.component(.weekday, from: first) // 1 = Sunday
        let leading = max(weekdayOfFirst - calendar.firstWeekday, 0)

        var cells: [Date?] = Array(repeating: nil, count: leading)
        for d in 0..<count {
            cells.append(calendar.date(byAdding: .day, value: d, to: first))
        }
        while cells.count % 7 != 0 { cells.append(nil) }
        return cells
    }

    // MARK: Layout Constants

    private let gridColumns = Array(
        repeating: GridItem(.flexible(), spacing: 6),
        count: 7
    )

    // MARK: Body

    var body: some View {
        ZStack {
            ScrollView {
                VStack(spacing: 16) {
                    if presentationMode == .monthGrid {
                        monthHeader
                        if textSize >= .xxLarge {
                            datedReadings
                        } else {
                            weekdayHeader
                            calendarGrid
                        }
                    } else {
                        TactileDateWheel(
                            selectedDate: $selectedDate,
                            entries: entries,
                            language: language,
                            onSelectDate: { date in
                                displayedMonth = date
                            }
                        )
                    }

                    if presentationMode != .monthGrid || textSize < .xxLarge {
                        detailPanel
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
            .scrollContentBackground(.hidden)
            .scrollIndicators(.hidden)
        }
        .ceremonialLiturgicalAtmosphere(
            named: selectedDayEntries.first?.liturgical.color ?? "Gold",
            rank: selectedDayEntries.first?.liturgical.rank ?? "Feria"
        )
        .navigationTitle(navigationTitle)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbarBackground(AnnoTheme.narthex, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Picker(language == .vietnamese ? "Cách xem lịch" : "Calendar view", selection: $presentationMode) {
                    Image(systemName: "square.grid.3x3.fill")
                        .accessibilityLabel(language == .vietnamese ? "Theo tháng" : "Month")
                        .tag(CalendarPresentationMode.monthGrid)
                    Image(systemName: "slider.horizontal.3")
                        .accessibilityLabel(language == .vietnamese ? "Chọn ngày" : "Date picker")
                        .tag(CalendarPresentationMode.tactileWheel)
                }
                .pickerStyle(.segmented)
                .frame(width: 88)
                .sensoryFeedback(.selection, trigger: presentationMode)
            }
        }
    }

    // MARK: - Month Header

    private var monthHeader: some View {
        HStack(spacing: 12) {
            Button {
                Haptics.light()
                changeMonth(by: -1)
            } label: {
                Image(systemName: "chevron.left")
                    .font(Typography.subheadlineSemiboldSerif)
                    .foregroundStyle(AnnoTheme.goldLeaf)
                    .frame(width: 48, height: 48)
                    .background(AnnoTheme.choir)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(AnnoTheme.ash, lineWidth: 1))
            }
            .accessibilityLabel(language == .vietnamese ? "Tháng trước" : "Previous month")

            Spacer()

            Text(monthYearFormatter.string(from: displayedMonth).localizedCapitalized)
                .font(Typography.title2BoldSerif)
                .foregroundStyle(AnnoTheme.vellum)
                .monospacedDigit()

            Spacer()

            Button {
                Haptics.light()
                changeMonth(by: 1)
            } label: {
                Image(systemName: "chevron.right")
                    .font(Typography.subheadlineSemiboldSerif)
                    .foregroundStyle(AnnoTheme.goldLeaf)
                    .frame(width: 48, height: 48)
                    .background(AnnoTheme.choir)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(AnnoTheme.ash, lineWidth: 1))
            }
            .accessibilityLabel(language == .vietnamese ? "Tháng sau" : "Next month")
        }
        .padding(.top, 4)
    }

    // Seven columns cannot fit large system type. Reading rows open the same dated entries.
    private var datedReadings: some View {
        let month = isoFormatter.string(from: displayedMonth).prefix(7)
        let readings = entries.filter { $0.date.hasPrefix(month) }
        return LazyVStack(alignment: .leading, spacing: 16) {
            if readings.isEmpty {
                Text(language == .vietnamese ? "Tháng này chưa có bài đọc." : "No readings this month.")
            }
            ForEach(readings) { entry in
                Button {
                    onSelectEntry(entry)
                } label: {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(DevotionalDay.label(entry.date, language: language))
                            .font(.headline)
                            .foregroundStyle(AnnoTheme.gilt)
                        eventRow(entry)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("calendar.read." + entry.date)
            }
        }
    }

    // MARK: - Weekday Header

    private var weekdayHeader: some View {
        let en = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
        let vi = ["CN", "T2", "T3", "T4", "T5", "T6", "T7"]
        let symbols = (language == .english) ? en : vi

        return LazyVGrid(columns: gridColumns, spacing: 4) {
            ForEach(Array(symbols.enumerated()), id: \.offset) { idx, sym in
                Text(sym)
                    .font(Typography.captionSemiboldSerif)
                    .foregroundStyle(idx == 0 ? AnnoTheme.goldLeaf : AnnoTheme.incense)
                    .frame(maxWidth: .infinity)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    // MARK: - Calendar Grid

    private var calendarGrid: some View {
        LazyVGrid(columns: gridColumns, spacing: 10) {
            ForEach(Array(dayCells.enumerated()), id: \.offset) { _, cell in
                if let date = cell {
                    dayCell(for: date)
                } else {
                    AnnoTheme.clearRow.frame(height: 44)
                }
            }
        }
        .padding(12)
        .annoSurface(.research)
    }

    private func dayCell(for date: Date) -> some View {
        let dayNum = calendar.component(.day, from: date)
        let isToday = calendar.isDate(date, inSameDayAs: Date())
        let isSelected = calendar.isDate(date, inSameDayAs: selectedDate)
        let isSunday = calendar.component(.weekday, from: date) == 1

        let key = isoFormatter.string(from: date)
        let dayEntries = entriesByDate[key] ?? []
        let dotColors = Array(dayEntries.prefix(2)).map { liturgicalColor(for: $0.liturgical.color) }

        return Button {
            Haptics.selection()
            withAnimation(reduceMotion ? nil : AnnoMotion.selection) {
                selectedDate = date
            }
        } label: {
            VStack(spacing: 4) {
                ZStack {
                    let sacredIntensity = dayEntries
                        .map { SacredIntensity.from(rank: $0.liturgical.rank) }
                        .max() ?? .ordinary
                    let aureoleTint = dayEntries.first.map {
                        liturgicalColor(for: $0.liturgical.color)
                    } ?? AnnoTheme.goldLeaf

                    if sacredIntensity > .ordinary && !isSelected {
                        SacredAureole(
                            tint: aureoleTint,
                            intensity: sacredIntensity,
                            diameter: sacredIntensity == .solemnity ? 40 : 36
                        )
                    }

                    if isSelected {
                        Circle()
                            .fill(AnnoTheme.goldLeaf)
                            .frame(width: 32, height: 32)
                            .shadow(
                                color: sacredIntensity == .solemnity
                                    ? AnnoTheme.gilt.opacity(0.45)
                                    : .clear,
                                radius: sacredIntensity == .solemnity ? 8 : 0
                            )
                    } else if isToday {
                        Circle()
                            .stroke(AnnoTheme.goldLeaf, lineWidth: 1.4)
                            .frame(width: 32, height: 32)
                    }

                    Text("\(dayNum)")
                        .font(Typography.captionBold.monospacedDigit())
                        .foregroundStyle(
                            isSelected
                                ? AnnoTheme.narthex
                                : (isSunday ? AnnoTheme.goldLeaf : AnnoTheme.vellum)
                        )
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(height: 40)

                HStack(spacing: 3) {
                    if dotColors.isEmpty {
                        Circle().fill(AnnoTheme.clearRow).frame(width: 4, height: 4)
                    } else {
                        ForEach(Array(dotColors.enumerated()), id: \.offset) { _, color in
                            Circle().fill(color).frame(width: 4, height: 4)
                        }
                    }
                }
                .frame(height: 6)
            }
            .frame(maxWidth: .infinity, minHeight: 44)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier((dayEntries.isEmpty ? "calendar.empty." : "calendar.day.") + key)
        .accessibilityLabel(accessibilityLabel(for: date, entriesCount: dayEntries.count))
        .accessibilityAddTraits(isSelected ? [.isSelected] : [])
    }

    private func accessibilityLabel(for date: Date, entriesCount: Int) -> String {
        let dateString = fullDateFormatter.string(from: date)
        if entriesCount == 0 {
            return language == .english
                ? "\(dateString). No events."
                : "\(dateString). Không có bài đọc."
        }
        return language == .english
            ? "\(dateString). \(entriesCount) event(s)."
            : "\(dateString). \(entriesCount) bài đọc."
    }

    // MARK: - Detail Panel

    private var detailPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(fullDateFormatter.string(from: selectedDate).localizedCapitalized)
                .font(Typography.headlineSerif)
                .foregroundStyle(AnnoTheme.vellum)
                .fixedSize(horizontal: false, vertical: true)

            if selectedDayEntries.isEmpty {
                AnnoStateView(
                    symbol: AnnoSymbol.calendar,
                    title: language == .english ? "Outside this collection" : "Ngoài bộ sưu tập này",
                    message: language == .english
                        ? "Choose a reading from July 3 through December 31, 2026."
                        : "Chọn một bài đọc từ ngày 3 tháng 7 đến ngày 31 tháng 12 năm 2026.",
                    tint: AnnoTheme.incense
                )
            } else {
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(selectedDayEntries, id: \.id) { entry in
                        eventRow(entry)
                    }
                }
            }

            Button {
                Haptics.light()
                if let first = selectedDayEntries.first {
                    onSelectEntry(first)
                }
            } label: {
                Text(language == .english ? "Read this entry" : "Đọc bài này")
                    .font(Typography.headlineSerif)
                    .foregroundStyle(AnnoTheme.narthex)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(selectedDayEntries.isEmpty ? AnnoTheme.ash : AnnoTheme.goldLeaf)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .accessibilityIdentifier("calendar.open")
            .disabled(selectedDayEntries.isEmpty)
            .padding(.top, 4)
        }
        .annoSurface(selectedSacredIntensity == .solemnity ? .devotional : .base)
        .id(selectedDateKey)
        .transition(.opacity.combined(with: .move(edge: .bottom)))
        .animation(reduceMotion ? nil : AnnoMotion.reveal, value: selectedDateKey)
    }

    // MARK: - Event Row

    private func eventRow(_ entry: AnnoEntry) -> some View {
        let loc = LocalizedEntryText(entry: entry, language: language)

        return HStack(alignment: .top, spacing: 10) {
            RoundedRectangle(cornerRadius: 2)
                .fill(liturgicalColor(for: entry.liturgical.color))
                .frame(width: 4)

            VStack(alignment: .leading, spacing: 4) {
                if language == .vietnamese && !entry.hasVietnameseReading {
                    Text("Chỉ có tiếng Anh").font(.headline).foregroundStyle(AnnoTheme.gilt)
                }
                Text(loc.title)
                    .font(.body)
                    .multilineTextAlignment(.leading)
                    .foregroundStyle(AnnoTheme.vellum)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)
        }
        .padding(10)
        .background(AnnoTheme.surfaceInset)
        .clipShape(RoundedRectangle(cornerRadius: AnnoTheme.radiusCompact, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AnnoTheme.radiusCompact, style: .continuous)
                .stroke(AnnoTheme.borderSubtle, lineWidth: 1)
        )
    }

    // MARK: - Helpers

    private func liturgicalColor(for raw: String) -> Color {
        switch raw.lowercased() {
        case "red":              return AnnoTheme.crimson
        case "green":            return AnnoTheme.verdigris
        case "white":            return AnnoTheme.vellum
        case "violet", "purple": return AnnoTheme.advent
        case "gold":             return AnnoTheme.goldLeaf
        default:                 return AnnoTheme.incense
        }
    }

    private func changeMonth(by value: Int) {
        guard let newMonth = calendar.date(byAdding: .month, value: value, to: displayedMonth) else {
            return
        }
        withAnimation(reduceMotion ? nil : AnnoMotion.reveal) {
            displayedMonth = newMonth
            // If the selected date falls outside the new month, snap to the first day.
            if !calendar.isDate(selectedDate, equalTo: newMonth, toGranularity: .month) {
                selectedDate = startOfMonth(for: newMonth)
            }
        }
    }

    private func startOfMonth(for date: Date) -> Date {
        let comps = calendar.dateComponents([.year, .month], from: date)
        return calendar.date(from: comps) ?? date
    }
}

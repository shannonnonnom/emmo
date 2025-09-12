import Foundation

struct DailyMoodEntry: Codable, Identifiable, Hashable {
    var id: String { dateKey }
    let dateKey: String   // "yyyy-MM-dd"
    let emotion: Emotion

    init(date: Date, emotion: Emotion) {
        self.dateKey = DailyMoodEntry.normalize(date)
        self.emotion = emotion
    }

    static func normalize(_ date: Date) -> String {
        let cal = Calendar.current
        let comps = cal.dateComponents([.year, .month, .day], from: date)
        let normalized = cal.date(from: comps) ?? date
        let fmt = DateFormatter()
        fmt.calendar = cal
        fmt.locale = Locale(identifier: "en_US_POSIX")
        fmt.dateFormat = "yyyy-MM-dd"
        return fmt.string(from: normalized)
    }

    static func key(year: Int, month: Int, day: Int) -> String {
        String(format: "%04d-%02d-%02d", year, month, day)
    }
}

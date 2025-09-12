import Foundation
import SwiftUI

@MainActor
final class MoodStore: ObservableObject {
    @Published private(set) var entries: [String: Emotion] = [:] // dateKey -> emotion

    private let storageKey = "MoodStore.entries.v1"

    init() {
        load()
    }

    // 設定某日心情
    func setMood(for date: Date, emotion: Emotion) {
        let key = DailyMoodEntry.normalize(date)
        entries[key] = emotion
        save()
    }

    // 取得某日心情
    func mood(for date: Date) -> Emotion? {
        let key = DailyMoodEntry.normalize(date)
        return entries[key]
    }

    // 取得某月所有紀錄
    func entries(forMonthOf date: Date) -> [DailyMoodEntry] {
        let cal = Calendar.current
        let comps = cal.dateComponents([.year, .month], from: date)
        return entries.compactMap { (key, emo) in
            guard let d = Self.date(fromKey: key) else { return nil }
            let dc = cal.dateComponents([.year, .month], from: d)
            guard dc.year == comps.year && dc.month == comps.month else { return nil }
            return DailyMoodEntry(date: d, emotion: emo)
        }.sorted { $0.dateKey < $1.dateKey }
    }

    // 當月統計：各情緒次數
    func monthlyCounts(for date: Date) -> [Emotion: Int] {
        var counts: [Emotion: Int] = [:]
        for e in Emotion.allCases { counts[e] = 0 }
        for entry in entries(forMonthOf: date) {
            counts[entry.emotion, default: 0] += 1
        }
        return counts
    }

    // 代表色（比例最高；平手時取最近日期出現者）
    func representativeEmotion(for date: Date) -> Emotion? {
        let monthEntries = entries(forMonthOf: date)
        guard !monthEntries.isEmpty else { return nil }

        let counts = monthlyCounts(for: date)
        let maxCount = counts.values.max() ?? 0
        let tied = counts.filter { $0.value == maxCount }.map { $0.key }
        if tied.count == 1 { return tied.first }

        // 平手：取最近日期出現的情緒
        for entry in monthEntries.sorted(by: { $0.dateKey > $1.dateKey }) {
            if tied.contains(entry.emotion) { return entry.emotion }
        }
        return tied.first
    }

    // MARK: - Persistence

    private func save() {
        do {
            let data = try JSONEncoder().encode(entries)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("Failed to save entries: \(error)")
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            let decoded = try JSONDecoder().decode([String: Emotion].self, from: data)
            self.entries = decoded
        } catch {
            print("Failed to load entries: \(error)")
        }
    }

    // Helper
    private static func date(fromKey key: String) -> Date? {
        let fmt = DateFormatter()
        fmt.locale = Locale(identifier: "en_US_POSIX")
        fmt.dateFormat = "yyyy-MM-dd"
        return fmt.date(from: key)
    }
}

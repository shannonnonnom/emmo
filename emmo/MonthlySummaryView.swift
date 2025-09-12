import SwiftUI

struct MonthlySummaryView: View {
    @EnvironmentObject private var store: MoodStore
    @State private var monthDate: Date = Date()

    private var counts: [(Emotion, Int)] {
        let dict = store.monthlyCounts(for: monthDate)
        return Emotion.allCases.map { ($0, dict[$0] ?? 0) }
    }

    private var total: Int {
        counts.map { $0.1 }.reduce(0, +)
    }

    private var representative: Emotion? {
        store.representativeEmotion(for: monthDate)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                DatePicker("月份", selection: $monthDate, displayedComponents: .date)
                    .datePickerStyle(.compact)

                if total == 0 {
                    Text("本月尚無資料")
                        .foregroundStyle(.secondary)
                } else {
                    // 簡易條狀比例圖
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(counts, id: \.0) { emo, cnt in
                            HStack {
                                Text(emo.displayName)
                                    .frame(width: 100, alignment: .leading)
                                GeometryReader { geo in
                                    let width = geo.size.width
                                    let ratio = total > 0 ? CGFloat(cnt) / CGFloat(total) : 0
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(emo.color.opacity(0.8))
                                        .frame(width: width * ratio, height: 14)
                                        .animation(.easeOut(duration: 0.3), value: cnt)
                                }
                                .frame(height: 14)
                                Text("\(cnt)")
                                    .frame(width: 36, alignment: .trailing)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .padding(.top, 8)

                    Divider().padding(.vertical, 8)

                    if let rep = representative {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack(spacing: 10) {
                                Circle()
                                    .fill(rep.color)
                                    .frame(width: 18, height: 18)
                                Text("本月代表色：\(rep.displayName)")
                                    .font(.headline)
                            }
                            Text(rep.advice)
                                .font(.body)
                                .foregroundStyle(.primary)
                                .padding(12)
                                .background(rep.color.opacity(0.15))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    } else {
                        Text("尚未有代表色")
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer(minLength: 20)
            }
            .padding()
        }
        .navigationTitle("月底總結")
    }
}

#Preview {
    MonthlySummaryView().environmentObject(MoodStore())
}

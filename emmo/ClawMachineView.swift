import SwiftUI

struct ClawMachineView: View {
    @EnvironmentObject private var store: MoodStore
    @State private var monthDate: Date = Date()

    var monthEntries: [DailyMoodEntry] {
        store.entries(forMonthOf: monthDate)
    }

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                DatePicker("月份", selection: $monthDate, displayedComponents: .date)
                    .datePickerStyle(.compact)
                Spacer()
            }
            .padding(.horizontal)

            ZStack(alignment: .top) {
                // 機台外框
                RoundedRectangle(cornerRadius: 20)
                    .strokeBorder(.secondary, lineWidth: 2)
                    .background(RoundedRectangle(cornerRadius: 20).fill(.ultraThinMaterial))
                    .frame(height: 360)
                    .padding(.horizontal)

                // 夾子
                VStack(spacing: 0) {
                    Rectangle()
                        .fill(.secondary.opacity(0.5))
                        .frame(width: 2, height: 60)
                    Image(systemName: "hand.draw.fill")
                        .font(.title2)
                        .foregroundStyle(.secondary)
                }
                .offset(y: 12)

                // 球體（把每日情緒作為彩色球堆疊）
                GeometryReader { geo in
                    let width = geo.size.width - 32
                    let height: CGFloat = 320
                    let originY: CGFloat = 80

                    let balls = layoutBalls(in: CGSize(width: width, height: height), count: monthEntries.count)
                    let pairs = zip(monthEntries, balls)

                    ZStack {
                        ForEach(Array(pairs.enumerated()), id: \.offset) { _, pair in
                            let entry = pair.0
                            let ball = pair.1
                            Circle()
                                .fill(entry.emotion.color.gradient)
                                .frame(width: ball.size, height: ball.size)
                                .position(x: ball.position.x + 16, y: ball.position.y + originY)
                                .shadow(radius: 1)
                                .overlay(
                                    Circle().stroke(.white.opacity(0.2), lineWidth: 1)
                                )
                                .help("\(entry.dateKey) - \(entry.emotion.displayName)")
                        }
                    }
                }
            }

            if monthEntries.isEmpty {
                Text("本月尚未有紀錄，快到日記頁選擇心情吧！")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .padding(.top, 8)
            } else {
                Text("已累積 \(monthEntries.count) 天的心情球")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .padding(.top, 8)
            }

            Spacer(minLength: 12)
        }
        .navigationTitle("娃娃機")
    }

    // 簡易的球體排列（隨機但可重現）
    private func layoutBalls(in size: CGSize, count: Int) -> [(position: CGPoint, size: CGFloat)] {
        var results: [(CGPoint, CGFloat)] = []
        guard count > 0 else { return results }

        var rng = SeededGenerator(seed: 42) // 固定種子，避免每次刷新重排
        for i in 0..<count {
            let s = CGFloat.random(in: 26...44, using: &rng)
            let x = CGFloat.random(in: s/2...(size.width - s/2), using: &rng)
            let y = CGFloat.random(in: s/2...(size.height - s/2), using: &rng)
            results.append((CGPoint(x: x, y: y), s))
        }
        return results
    }
}

// 可重現亂數
struct SeededGenerator: RandomNumberGenerator {
    private var state: UInt64
    init(seed: UInt64) { self.state = seed }
    mutating func next() -> UInt64 {
        state = state &* 6364136223846793005 &+ 1442695040888963407
        return state
    }
}

#Preview {
    ClawMachineView().environmentObject(MoodStore())
}

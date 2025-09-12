import SwiftUI

struct DiaryView: View {
    @EnvironmentObject private var store: MoodStore
    @State private var selectedDate: Date = Date()

    private let grid = [GridItem(.adaptive(minimum: 90), spacing: 16)]

    var body: some View {
        VStack(spacing: 16) {
            DatePicker("選擇日期", selection: $selectedDate, displayedComponents: .date)
                .datePickerStyle(.compact)
                .padding(.horizontal)

            if let emo = store.mood(for: selectedDate) {
                HStack(spacing: 8) {
                    Text("已選擇：")
                    Label(emo.displayName, systemImage: emo.symbolName)
                        .padding(8)
                        .background(emo.color.opacity(0.2))
                        .clipShape(Capsule())
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.horizontal)
            } else {
                Text("尚未選擇這天的心情")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            ScrollView {
                LazyVGrid(columns: grid, spacing: 16) {
                    ForEach(Emotion.allCases) { emo in
                        Button {
                            store.setMood(for: selectedDate, emotion: emo)
                        } label: {
                            VStack(spacing: 8) {
                                ZStack {
                                    Circle()
                                        .fill(emo.color.opacity(0.85))
                                        .frame(width: 64, height: 64)
                                        .shadow(radius: 2, y: 1)
                                    Image(systemName: emo.symbolName)
                                        .font(.title2)
                                        .foregroundStyle(.white)
                                }
                                Text(emo.displayName)
                                    .font(.footnote)
                                    .foregroundStyle(.primary)
                            }
                            .padding(12)
                            .frame(maxWidth: .infinity)
                            .background(.thinMaterial)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("日記")
    }
}

#Preview {
    DiaryView().environmentObject(MoodStore())
}

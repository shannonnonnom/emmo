import Foundation

enum MixedAdviceProvider {
    // 針對常見組合提供客製片語（無方向性：A+B 與 B+A 一樣）
    private static let curated: [PairKey: String] = [
        PairKey(.ecstasy, .admiration): "喜悅中帶著欣賞，將熱情投入你看見的美好事物，讓成就自然綻放。",
        PairKey(.grief, .admiration): "在低潮裡仍能看見光亮，善待自己，也肯定你努力維持的溫柔。",
        PairKey(.rage, .grief): "情緒起伏與沈澱交織，先穩定呼吸，再把心中的重量慢慢放下。",
        PairKey(.amazement, .vigilance): "驚奇與警覺並存，勇敢探索同時設下邊界，安全感讓好奇走得更遠。",
        PairKey(.terror, .admiration): "不安中仍看見值得珍惜的事物，把焦慮化作照顧與行動的小步驟。",
        PairKey(.loathing, .admiration): "面對排斥時練習欣賞，轉換視角，也許會找到更自在的距離。"
    ]

    static func mixedPhrase(for a: Emotion, and b: Emotion) -> String {
        if let text = curated[PairKey(a, b)] {
            return text
        }
        // 預設組合規則：以兩者的短建議融合
        let base = "本月情緒在「\(a.displayName)」與「\(b.displayName)」之間來回。"
        let tipA = a.advice
        let tipB = b.advice
        return "\(base) 嘗試結合兩者的力量：\(tipA) 同時，\(tipB)"
    }

    // 無方向性鍵
    private struct PairKey: Hashable {
        let x: Emotion
        let y: Emotion
        init(_ a: Emotion, _ b: Emotion) {
            if a.rawValue <= b.rawValue {
                self.x = a; self.y = b
            } else {
                self.x = b; self.y = a
            }
        }
    }
}


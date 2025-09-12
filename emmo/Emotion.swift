import SwiftUI

enum Emotion: String, Codable, CaseIterable, Identifiable {
    case rage         // 淺粉紅色
    case vigilance    // 淺橘色
    case ecstasy      // 黃色
    case admiration   // 草綠色
    case terror       // 湖水綠
    case amazement    // 水藍色
    case grief        // 藍紫色
    case loathing     // 薰衣草紫色

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .rage: return "rage"
        case .vigilance: return "vigilance"
        case .ecstasy: return "ecstasy"
        case .admiration: return "admiration"
        case .terror: return "terror"
        case .amazement: return "amazement"
        case .grief: return "grief"
        case .loathing: return "loathing"
        }
    }

    // 建議的 SF Symbols 圖示
    var symbolName: String {
        switch self {
        case .rage: return "flame.fill"
        case .vigilance: return "exclamationmark.triangle.fill"
        case .ecstasy: return "sun.max.fill"
        case .admiration: return "leaf.fill"
        case .terror: return "bolt.fill"
        case .amazement: return "sparkles"
        case .grief: return "cloud.rain.fill"
        case .loathing: return "xmark.octagon.fill"
        }
    }

    // 指定顏色
    var color: Color {
        switch self {
        case .rage: return Color(.systemPink).opacity(0.9) // 淺粉紅
        case .vigilance: return Color.orange.opacity(0.8)  // 淺橘
        case .ecstasy: return Color.yellow                  // 黃
        case .admiration: return Color.green.opacity(0.8)   // 草綠
        case .terror: return Color.teal                     // 湖水綠
        case .amazement: return Color.cyan                  // 水藍
        case .grief: return Color.indigo                    // 藍紫
        case .loathing: return Color.purple.opacity(0.7)    // 薰衣草紫
        }
    }

    // 月底總結的小語（可依需求再調整）
    var advice: String {
        switch self {
        case .rage:
            return "最近情緒容易波動，記得深呼吸與適度休息，給自己一點緩衝空間。"
        case .vigilance:
            return "你很專注在風險與提醒，適度放鬆也能看見更多可能。"
        case .ecstasy:
            return "滿滿的喜悅！把好心情分享給身邊的人，彼此都會更有能量。"
        case .admiration:
            return "你看見了美好並心存欣賞，記得也把這份善意留給自己。"
        case .terror:
            return "面對不安時，試著把大目標拆成小步驟，一次完成一點點就好。"
        case .amazement:
            return "保持好奇與驚嘆，嘗試新的體驗，生活會持續帶來驚喜。"
        case .grief:
            return "允許自己感受悲傷，給自己時間與陪伴，需要時尋求支持。"
        case .loathing:
            return "對某些事感到排斥時，先接納自己的情緒，再尋找溫和的改善方式。"
        }
    }
}

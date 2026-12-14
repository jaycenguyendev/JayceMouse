import Foundation
import JayceMouseCore

enum UILanguage: String {
    case english, vietnamese, chinese

    var locale: Locale {
        switch self {
        case .english: return Locale(identifier: "en_US")
        case .vietnamese: return Locale(identifier: "vi_VN")
        case .chinese: return Locale(identifier: "zh_Hans")
        }
    }
}

extension AppLanguage {
    var resolved: UILanguage {
        switch self {
        case .english: return .english
        case .vietnamese: return .vietnamese
        case .chinese: return .chinese
        case .system:
            let lang = Locale.preferredLanguages.first ?? "en"
            if lang.hasPrefix("vi") { return .vietnamese }
            if lang.hasPrefix("zh") { return .chinese }
            return .english
        }
    }

    var displayName: String {
        switch self {
        case .system: return tr("System", "Theo hệ thống", "系统")
        case .english: return "English"
        case .vietnamese: return "Tiếng Việt"
        case .chinese: return "简体中文"
        }
    }
}

// Strings live in code rather than in .lproj resources: build-app.sh copies only the binary into
// the bundle, so a SwiftPM resource bundle would be missing from release builds, and switching
// language without a relaunch would mean swapping bundles by hand anyway.
enum L10n {
    static var current: UILanguage = .english
}

func tr(_ english: String, _ vietnamese: String, _ chinese: String) -> String {
    switch L10n.current {
    case .english: return english
    case .vietnamese: return vietnamese
    case .chinese: return chinese
    }
}

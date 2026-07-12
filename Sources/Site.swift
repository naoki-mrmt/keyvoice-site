import Foundation
import Ignite

@main
struct KeyVoiceWebsite {
    static func main() async {
        var site = KeyVoiceSite()

        do {
            try await site.publish()
        } catch {
            print(error.localizedDescription)
        }
    }
}

/// The KeyVoice marketing + legal website.
///
/// Force dark mode by supplying only a dark theme (no light theme means Ignite
/// won't emit an auto/system switcher), and layer the brand look on top with a
/// custom stylesheet loaded after Bootstrap.
struct KeyVoiceSite: Site {
    var name = "KeyVoice"
    var titleSuffix = " – KeyVoice"
    var url = URL(static: "https://naoki-mrmt.github.io/keyvoice-site")
    var language: Language = .japanese
    var author = "KeyVoice"
    var description: String? = "話すだけで、整った文章に。すべてデバイスの中で完結する、音声入力キーボード。"

    // Bundle the Bootstrap icon font locally so glyphs work offline / on Pages.
    var builtInIconsEnabled: BootstrapOptions = .localBootstrap

    // No light theme -> Ignite emits only the (default) dark theme with no
    // system toggle, and the brand stylesheet forces the charcoal look anyway.
    var lightTheme: (any Theme)? = nil

    // No RSS feed for a marketing site.
    var feedConfiguration: FeedConfiguration? = nil

    var homePage = Home()
    var layout = MainLayout()

    var staticPages: [any StaticPage] {
        Support()
        Privacy()
    }
}

import Foundation
import Ignite

/// The shared chrome for every page: a custom `<head>` that links the brand
/// stylesheet and favicon, a sticky top header, the page content, and a footer.
struct MainLayout: Layout {
    var body: some Document {
        Head {
            MetaLink(href: "/css/keyvoice.css", rel: .stylesheet)
            MetaLink(href: "/images/favicon.png", rel: "icon")
            MetaTag(name: "theme-color", content: "#141416")
        }

        Body {
            SiteHeader()
            content
            SiteFooter()
        }
    }
}

/// Sticky top navigation bar shared across all pages.
private struct SiteHeader: HTML {
    var body: some HTML {
        Section {
            Section {
                Link(target: "/") {
                    Image("/images/icon.png", description: "KeyVoice")
                        .class("kv-brand-icon")
                    Span("KeyVoice")
                        .class("kv-brand-name")
                }
                .class("kv-brand")

                Section {
                    Link("特長", target: "#features")
                    Link("サポート", target: "/support")
                    Link("プライバシー", target: "/privacy")
                }
                .class("kv-nav")
            }
            .class("kv-header-inner")
        }
        .class("kv-header")
    }
}

/// Footer with brand, tagline, and legal/support links.
private struct SiteFooter: HTML {
    var body: some HTML {
        Section {
            Section {
                Section {
                    Image("/images/icon.png", description: "KeyVoice")
                        .class("kv-brand-icon")
                    Span("KeyVoice")
                        .class("kv-brand-name")
                }
                .class("kv-brand")

                Text("すべてデバイスの中で完結する、音声入力キーボード。")
                    .class("kv-footer-tagline")

                Section {
                    Link("サポート", target: "/support")
                    Link("プライバシーポリシー", target: "/privacy")
                    Link("お問い合わせ", target: "mailto:n.bakupu@gmail.com")
                }
                .class("kv-footer-links")

                Text("© 2026 KeyVoice")
                    .class("kv-footer-copy")
            }
            .class("kv-footer-inner")
        }
        .class("kv-footer")
    }
}

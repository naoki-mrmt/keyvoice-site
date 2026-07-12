import Foundation
import Ignite

/// Privacy policy page required for App Store submission (プライバシーポリシーURL).
/// Content mirrors docs/store/privacy-policy.md.
struct Privacy: StaticPage {
    var title = "プライバシーポリシー"
    var path = "/privacy"
    var description = "KeyVoiceのプライバシーポリシー。本アプリはいかなる個人情報・利用データも収集しません。"

    var body: some HTML {
        Section {
            Text("プライバシーポリシー")
                .class("kv-doc-title")

            Text("最終更新日: 2026年7月11日")
                .class("kv-doc-meta")

            Text("KeyVoice（キーボイス、以下「本アプリ」）は、ユーザーのプライバシーを最優先に設計されています。本ポリシーは、本アプリが情報をどのように扱うかを説明します。")
                .class("kv-doc-lead")

            Text("収集する情報")
                .class("kv-doc-h2")
            Text("本アプリは、いかなる個人情報・利用データも収集しません。")
                .class("kv-doc-strong")
            List {
                Text("音声データ、書き起こしテキスト、整形後のテキストは、すべてお使いのiPhoneの中だけで処理されます。これらが端末の外部（当社サーバーや第三者を含む）へ送信されることは一切ありません。")
                Text("本アプリは、分析ツール（アナリティクスSDK）や広告トラッキングを一切組み込んでいません。")
                Text("アカウント登録・ログイン機能はなく、ユーザーを識別する情報を生成・送信しません。")
            }

            Text("端末内に保存される情報")
                .class("kv-doc-h2")
            List {
                Text("音声認識（Apple Speech）および文章整形（Apple Intelligence / Foundation Models）は、Appleが提供するオンデバイス処理機能を用い、すべて端末内で完結します。")
                Text("書き起こし履歴、ユーザー辞書、設定は、お使いのiPhoneの中にのみ保存されます。iCloudや外部サーバーへの同期は行いません。")
                Text("これらの端末内データは、本アプリを削除すると端末から消去されます。")
            }

            Text("第三者への提供")
                .class("kv-doc-h2")
            Text("本アプリはデータを収集しないため、第三者への提供・共有は一切行いません。")

            Text("マイクの使用について")
                .class("kv-doc-h2")
            Text("音声入力のため、本体アプリでマイクを使用します。取得した音声は端末内の音声認識にのみ用いられ、外部へ送信されることはありません。")

            Text("お問い合わせ")
                .class("kv-doc-h2")
            Text("本ポリシーに関するお問い合わせは、以下までご連絡ください。")
            Section {
                Link("n.bakupu@gmail.com", target: "mailto:n.bakupu@gmail.com")
                    .class("kv-doc-mail")
            }

            Text("改定")
                .class("kv-doc-h2")
            Text("本ポリシーを改定する場合は、本ページ上で最新版を掲載します。")
        }
        .class("kv-doc")
    }
}

import Foundation
import Ignite

/// Support page required for App Store submission (サポートURL).
/// Content mirrors docs/store/support-page.md.
struct Support: StaticPage {
    var title = "サポート"
    var path = "/support"
    var description = "KeyVoiceのサポート。お問い合わせ先とよくある質問。"

    private struct QA {
        let q: String
        let a: String
    }

    private let faqs: [QA] = [
        QA(q: "音声やテキストはどこかに送信されますか？",
           a: "いいえ。音声認識も文章の整形もすべてiPhoneの中だけで処理され、音声・テキストが外部に送信されることはありません。分析ログの収集や広告トラッキングも行っていません。"),
        QA(q: "AIによる整形が動きません。",
           a: "AIによる文章整形は、Apple Intelligenceに対応した機種（iPhone 15 Pro以降）で、設定＞Apple IntelligenceとSiri からApple Intelligenceを有効にしている場合に動作します。非対応機種・無効時は、整形なしの文字起こしがそのまま入力されます。"),
        QA(q: "キーボードで話しても反応しません。",
           a: "キーボード拡張はiOSの仕様上マイクを使えないため、録音は本体のKeyVoiceアプリ側で行います。他のアプリで初めて使うときは、一度本体アプリを開いて録音セッションを開始してください。また、設定＞一般＞キーボード でKeyVoiceを追加し「フルアクセス」を許可する必要があります。"),
        QA(q: "固有名詞が正しく変換されません。",
           a: "本体アプリの「設定＞辞書編集」で、読みと正しい表記のペアを登録してください。整形と音声認識の両方に反映されます。"),
        QA(q: "「フルアクセス」は何に使われますか？",
           a: "キーボードと本体アプリの間で、録音状態や書き起こし結果をやり取りするためだけに使用します。キーボード自体がマイクや通信にアクセスすることはありません。")
    ]

    var body: some HTML {
        Section {
            Text("サポート")
                .class("kv-doc-title")

            Text("KeyVoice（キーボイス）をご利用いただきありがとうございます。話すだけで整った文章になる、完全オンデバイスの音声入力キーボードです。")
                .class("kv-doc-lead")

            Text("お問い合わせ")
                .class("kv-doc-h2")
            Text("ご質問・不具合のご報告は、以下のメールアドレスまでお願いします。")
            Section {
                Link("n.bakupu@gmail.com", target: "mailto:n.bakupu@gmail.com")
                    .class("kv-doc-mail")
            }

            Text("よくある質問")
                .class("kv-doc-h2")

            ForEach(faqs) { item in
                Section {
                    Text(item.q).class("kv-faq-q")
                    Text(item.a).class("kv-faq-a")
                }
                .class("kv-faq-item")
            }

            Text("対応環境")
                .class("kv-doc-h2")
            List {
                Text("iOS 27以降")
                Text("AI整形機能: Apple Intelligence対応機種（iPhone 15 Pro以降）")
            }
        }
        .class("kv-doc")
    }
}

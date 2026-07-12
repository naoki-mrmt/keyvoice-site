import Foundation
import Ignite

struct Home: StaticPage {
    var title = "話すだけで、整った文章に。"
    var path = "/"
    var description = "すべてデバイスの中で完結する、音声入力キーボード。KeyVoiceは話すだけで整った文章になる、完全オンデバイスの音声入力キーボードです。"

    var body: some HTML {
        hero
        features
    }

    // MARK: - Hero

    private var hero: some HTML {
        Section {
            Section {
                // The signature glowing orb, recreated purely in CSS.
                Section {
                    Section {}.class("kv-orb-core")
                }
                .class("kv-orb")

                Text("話すだけで、整った文章に。")
                    .class("kv-hero-title")

                Text("すべてデバイスの中で完結する、音声入力キーボード。")
                    .class("kv-hero-subtitle")

                Span("App Store で近日公開")
                    .class("kv-badge")
            }
            .class("kv-hero-inner")
        }
        .class("kv-hero")
    }

    // MARK: - Features

    private var features: some HTML {
        Section {
            ForEach(Feature.all) { feature in
                Section {
                    Section {
                        Span(feature.number)
                            .class("kv-feature-num")
                        Span(feature.eyebrow)
                            .class("kv-feature-eyebrow")
                        Text(feature.title)
                            .class("kv-feature-title")
                        Text(feature.detail)
                            .class("kv-feature-detail")
                    }
                    .class("kv-feature-copy")

                    Section {
                        Image("/images/\(feature.image)", description: feature.title)
                            .resizable()
                            .class("kv-feature-img")
                    }
                    .class("kv-feature-media")
                }
                .class("kv-feature")
            }
        }
        .id("features")
        .class("kv-features")
    }
}

/// A single marketing feature block, faithful to docs/store/description-ja.txt.
private struct Feature {
    let number: String
    let eyebrow: String
    let title: String
    let detail: String
    let image: String

    static let all: [Feature] = [
        Feature(
            number: "01",
            eyebrow: "完全オンデバイス",
            title: "すべてオンデバイス、だから安心して話せる",
            detail: "文字起こし（音声認識）も文章の整形（Apple Intelligence）も、処理はすべてiPhone本体の中だけで完結します。音声データや文章がサーバーやクラウドAIへ送られることはありません。分析ログの収集も広告トラッキングも行っていません。",
            image: "frame1-dictating.png"
        ),
        Feature(
            number: "02",
            eyebrow: "オーブに話すだけ",
            title: "タップして話すと、文字がその場で流れ込む",
            detail: "キーボードにボタンもメニューもありません。中央にあるのは、雲のように揺らぐひとつのオーブだけ。話している間、文字はその場でどんどん入力欄に流れ込み、話し終えてタップすると数秒で整った文章に置き換わります。",
            image: "frame2-streaming.png"
        ),
        Feature(
            number: "03",
            eyebrow: "✨ ボイス編集",
            title: "声でその場修正",
            detail: "整形が終わった直後だけ、オーブの横に「音声で編集」が現れます。もう一度タップして「もっと丁寧に」「敬語にして」のように話すだけで、いま入力したばかりの文章を声だけで書き直せます。打ち直しは不要です。",
            image: "frame3-cleaning.png"
        ),
        Feature(
            number: "04",
            eyebrow: "スタイル切替",
            title: "用途に合わせて話し方を変える",
            detail: "オーブを長押しすると整形スタイルを切り替えられます。そのまま／整える／敬語／カジュアル／箇条書き。メッセージには「整える」、目上の方への連絡には「敬語」など、その場でワンタップで使い分けられます。",
            image: "frame4-styles.png"
        ),
        Feature(
            number: "05",
            eyebrow: "ユーザー辞書",
            title: "固有名詞も正しく届く",
            detail: "会社名・製品名・人名など、AI音声入力が間違えやすい言葉は、読みと正しい表記のペアであらかじめ辞書に登録できます。登録した語は整形時に参照されるだけでなく、音声認識のヒントにも渡され、聞き取りの精度そのものを底上げします。",
            image: "frame5-dictionary.png"
        ),
        Feature(
            number: "06",
            eyebrow: "動作条件",
            title: "動作条件について（正直に書きます）",
            detail: "推奨環境はiOS 27以降。AIによる文章整形が有効になるのは、Apple Intelligence対応機種（iPhone 15 Pro以降）で有効化している場合のみです。非対応機種でも音声入力キーボードとして動作し、素の文字起こしがそのまま入力されます。キーボードの「フルアクセス」許可が必要です。",
            image: "frame6-setup.png"
        )
    ]
}

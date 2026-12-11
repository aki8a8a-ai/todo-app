# App Store 提出手順

アプリ名: タスク観測所 / Bundle ID: `com.aki8a8a.taskobservatory` / Team: `NCL2A25T2B`
対応: iPhone 専用(iOS 16以上)。データは端末内(localStorage)にのみ保存、通信・課金・広告なし。
「メモに保存」ボタンで、タスク一覧をテキストとして共有シート経由で「メモ」アプリ等へ保存できる。

## 1. ビルド(アーカイブ)
```bash
cd ios
xcodegen generate
xcodebuild -project TaskObservatory.xcodeproj -scheme TaskObservatory -destination 'generic/platform=iOS' -archivePath build/TaskObservatory-iOS.xcarchive -allowProvisioningUpdates archive
```
ビルド番号を上げるときは `project.yml` の `CURRENT_PROJECT_VERSION` を増やす。

## 2. App Store Connect でアプリを作る(本人の操作)
https://appstoreconnect.apple.com → マイApp → ＋ → 新規App
- プラットフォーム: iOS
- 名前: タスク観測所 / 言語: 日本語 / Bundle ID: com.aki8a8a.taskobservatory / SKU: taskobservatory

## 3. アップロード
Xcode の Organizer(Window > Organizer)で該当アーカイブを選び「Distribute App > App Store Connect > Upload」。
またはコマンドで:
```bash
xcodebuild -exportArchive -archivePath build/TaskObservatory-iOS.xcarchive -exportOptionsPlist ExportOptions.plist -exportPath build/export -allowProvisioningUpdates
```

## 4. ストア情報(App Store Connect で入力)
- カテゴリ: 仕事効率化 / 年齢制限: 4+ / 価格: 無料
- 説明文(案): 期限と重要度でタスクを並べ、「どれからやる?」が一目で分かるタスク管理アプリ。完了率リング、1週間の完了グラフ、カテゴリ別の進み具合つき。データは端末内にのみ保存されます。
- キーワード(案): タスク,ToDo,タスク管理,期限,優先度,習慣
- スクリーンショット: iPhone 6.9インチ(1枚以上)。「メモに保存」の共有シートの画面も入れると機能が伝わる
- プライバシー: 「データを収集しない」を選択
- サポートURL(必須): https://github.com/aki8a8a-ai/todo-app
- プライバシーポリシーURL(必須): 別途用意が必要
- 輸出コンプライアンス: 暗号化は標準のみ(Info.plist設定済み: 非対象)

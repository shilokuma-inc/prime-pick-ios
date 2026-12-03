# prime-pick-ios
素数クイズアプリ

## Environment
- Xcode 26.6
- iOS 17.0+

## Status

| branch \ workflow | Build | Upload |
| --- | --- | --- |
| main | [![Build/main](https://github.com/shilokuma-inc/prime-pick-ios/actions/workflows/build-main.yml/badge.svg)](https://github.com/shilokuma-inc/prime-pick-ios/actions/workflows/build-main.yml) | |
| develop | [![Build/develop](https://github.com/shilokuma-inc/prime-pick-ios/actions/workflows/build-develop.yml/badge.svg)](https://github.com/shilokuma-inc/prime-pick-ios/actions/workflows/build-develop.yml) | [![Upload](https://github.com/shilokuma-inc/prime-pick-ios/actions/workflows/upload.yml/badge.svg?branch=develop)](https://github.com/shilokuma-inc/prime-pick-ios/actions/workflows/upload.yml?query=branch%3Adevelop) |

## App Store の掲載情報

スクリーンショットと説明文は、手動で発火する GitHub Actions で App Store Connect の編集中バージョンに反映する（詳しくは [CLAUDE.md](CLAUDE.md) の「App Store の掲載情報」）。

| workflow | 内容 |
| --- | --- |
| [![Screenshots/App Store](https://github.com/shilokuma-inc/prime-pick-ios/actions/workflows/app-store-screenshots.yml/badge.svg)](https://github.com/shilokuma-inc/prime-pick-ios/actions/workflows/app-store-screenshots.yml) | スクリーンショットを撮って反映する（`AppStore/screenshots.json`。`release/**` から実行する） |
| [![Metadata/App Store](https://github.com/shilokuma-inc/prime-pick-ios/actions/workflows/app-store-metadata.yml/badge.svg)](https://github.com/shilokuma-inc/prime-pick-ios/actions/workflows/app-store-metadata.yml) | 名前・サブタイトル・説明文・キーワード・最新情報・URL・審査メモを反映する（`AppStore/metadata/*.json`。既定は dry-run） |
| [![Creative assets/App Store](https://github.com/shilokuma-inc/prime-pick-ios/actions/workflows/app-store-creative-assets.yml/badge.svg)](https://github.com/shilokuma-inc/prime-pick-ios/actions/workflows/app-store-creative-assets.yml) | プロダクトページのヘッダーと検索結果の画像を反映する（`AppStore/creative/`。既定は dry-run）。配置していない古い画像を Asset Library から消す（`cleanup`） |

## 広告（AdMob）

- [広告のリリース前に人間がする作業](docs/ads-release-checklist.md)（本番 ID の差し替え箇所・AdMob / App Store Connect の作業・実機確認）
- [広告まわりのプライバシーの文案](docs/ads-privacy-drafts.md)（プライバシーポリシーの追記案・「App のプライバシー」の回答案）

## License

© 2024 Takumi Muraishi. All rights reserved. 詳しくは [LICENSE](LICENSE) を見てください。

- リポジトリは CI のために public にしていますが、オープンソースではありません。ソースコード・絵・App Store の掲載情報の複製、改変、再配布、ストアへの提出は、書面での許可がない限りできません（GitHub の利用規約が認める閲覧と fork は除きます）
- このアプリの名前、アイコン、キャラクターを、ほかのアプリに使うこともできません
- フォントや音、Swift package など第三者の素材は、それぞれのライセンスのままです
- 2026 年 12 月 3 日にこの表示を入れる前の版は MIT License でした。その許諾は当時の版には引き続き及びますが、この表示を入れた後に加えた内容・変えた内容には及びません

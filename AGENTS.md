# Repository Guidelines

## 応答と進め方

- 応答は日本語で簡潔かつ丁寧に行う。
- 要件，対象リソース，環境，期待する差分が不明な場合は，推測で Terraform の変更を進めず，実装前に依頼者へ確認する。
- 明示的な指示がない限り，代替案やフォールバック手順は提示しない。
- 複雑な作業では，必要に応じて調査，設計，実装，レビュー，QA の観点を分けて検討し，作業漏れを防ぐ。

## プロジェクト構成

このプロジェクトでは Terraform で Cloudflare と New Relic の設定を管理する。
ルート直下にはプロバイダ，変数，出力，Cloudflare 関連のリソースを配置している。
`observe/` 配下には New Relic のリソースを配置している。
ステートは S3 に保存し，terraform plan と apply は GitHub Actions で実行する。

## 関連リポジトリ

- [hiroxto/infrastructure-bootstrap](https://github.com/hiroxto/infrastructure-bootstrap): ステートを保存する S3 バケットと，GitHub Actions が使用する IAM ロールを管理する。
- [hiroxto/home-server-infrastructure](https://github.com/hiroxto/home-server-infrastructure): 自宅サーバーで稼働するサービスの Docker Compose 設定と，各サービスで使用する設定ファイルを管理する。
- [hiroxto/home-server-infrastructure-docker](https://github.com/hiroxto/home-server-infrastructure-docker): `home-server-infrastructure` で使用する Docker イメージの Dockerfile と，GitHub Container Registry へデプロイするための設定を管理する。

## 開発で使用する主要コマンド

- `mise run init`: 初期化する
- `mise run fmt`: コードを整形する
- `mise run validate`: 構文と設定を検証する
- `mise run ci`: fmt, validate をまとめて実行する

## コード変更後の確認内容

Terraform のコード変更後は少なくとも `mise run fmt` と `mise run validate` を実行する。
リソース差分が発生する変更では，PR の CI で実行される plan の結果を見て，想定通りの差分になっていることを確認する。
マージ後に GitHub Actions で apply が実行されるため，ローカルでの apply は行わない。

# Repository Guidelines

## 関連リポジトリ

- [hiroxto/infrastructure-bootstrap](https://github.com/hiroxto/infrastructure-bootstrap): ステートを保存する S3 バケットと，GitHub Actions が使用する IAM ロールを管理する。
- [hiroxto/home-server-infrastructure](https://github.com/hiroxto/home-server-infrastructure): 自宅サーバーで稼働するサービスの Docker Compose 設定と，各サービスで使用する設定ファイルを管理する。
- [hiroxto/home-server-infrastructure-docker](https://github.com/hiroxto/home-server-infrastructure-docker): `home-server-infrastructure` で使用する Docker イメージの Dockerfile と，GitHub Container Registry へデプロイするための設定を管理する。

## コード変更後の確認内容

Terraform のコード変更後は少なくとも `mise run fmt` と `mise run validate` を実行する。
リソース差分が発生する変更では，PR の CI で実行される plan の結果を見て，想定通りの差分になっていることを確認する。
マージ後に GitHub Actions で apply が実行されるため，ローカルでの apply は行わない。

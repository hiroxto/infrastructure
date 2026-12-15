# infrastructure

インフラ周りを Terraform で IaC にするプロジェクト。

現状は Cloudflare 関連のみを管理しているが将来的には管理対象を増やす。

管理対象
- Cloudflare
  - Cloudflare Registrar
    - Record
    - Email Routing
  - Cloudflare Notifications
  - Cloudflare Pages (一部プロジェクトのみ)
  - Zero Trust
  - その他 Terraform で扱えるリソース
- New Relic
  - 自宅サーバーと Cloudflare 関連のみ

プルリクエスト作成後の plan や，マージ後の apply は GitHub Actions で自動的に実行される。

## 管理しているドメイン

このプロジェクトでは以下のドメインを管理している。

- hiroxto.net

## セットアップ

### Terraform をインストール

mise を使用して Terraform をインストールする。

```bash
mise install
```

### 初期化

```bash
mise run init
```

## GitHub Actions の設定

### 変数

Terraform の変数は GitHub Actions の Secrets に登録する。
secrets.auto.tfvars.example を secrets.auto.tfvars へコピーして値を設定し，まとめて登録する。

```bash
cp secrets.auto.tfvars.example secrets.auto.tfvars
gh secret set --env-file secrets.auto.tfvars
```

### AWS の認証

ステートを保存する S3 には，OIDC で IAM ロールを引き受けて接続する。
IAM ロールと S3 バケットは [hiroxto/infrastructure-bootstrap](https://github.com/hiroxto/infrastructure-bootstrap) で管理している。

以下の Secrets に IAM ロールの ARN を登録する。

- `AWS_PLAN_ROLE_ARN`: plan で使用する
- `AWS_APPLY_ROLE_ARN`: apply で使用する

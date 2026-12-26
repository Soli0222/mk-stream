# 開発ガイド

Misskey の WebSocket ストリームを購読し、カスタム絵文字の変更を通知する Go アプリケーションです。

## 検証

リポジトリルートで実行します。Go のバージョンは `go.mod`、golangci-lint のバージョンは `.github/workflows/test.yaml` を参照してください。

```sh
go mod tidy -diff
golangci-lint run
go test -race -count=1 ./...
go build ./...
```

ローカル QA では実 Misskey に接続せず、テスト用に隔離された環境変数と `.env` で設定読み込みを検証します。 手順は [README](README.md#外部認証なしのローカル-qa) を参照してください。

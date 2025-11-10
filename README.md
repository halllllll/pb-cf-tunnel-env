# simple pb cf-tunnel env
すぐ忘れるのでメモがてら

PocketBase を Cloudflare Tunnel で使うシンプルなコンテナ環境。手元での動作確認用

- Cloudflare の管理画面から Tunnel のトークンを取得して`.env`に置き換え
- Tunnel の `Published application routes`　の Service に`http://<container service name>:<container port number>`を設定する
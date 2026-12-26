# SQLite → Pure Go（macOS / Apple Silicon）

1. Codex でこの README と AGENTS.md がある go-sqlite-playground フォルダをローカルプロジェクトとして開く。既存の SQLite ソース内には展開しない。
2. [Goal 1](prompts/goal-1.txt) を /goal から全文送る。環境確認は自動。単独で確認する場合は sh scripts/check-mac.sh を実行する。初回は公式ミラーの取得にネット接続が必要。GitHub への Push は不要。
3. 固定版、除外理由、負例の検出結果と SCOPE.md の FROZEN を確認する。変更が必要なら Goal 1 で再確定する。
4. 同じフォルダで [Goal 2](prompts/goal-2.txt) を送る。別のスレッドでも同じファイルを使う。両方を同時に実行しない。

中断したら PROGRESS.md と差分を確認し、同じゴールを再開する。再投入する場合も固定版と進捗を保持する。SQLite 本体、Makefile、移植コードは初期配布物に含まない。

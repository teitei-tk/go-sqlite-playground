# 移植範囲

## 固定方針

https://github.com/sqlite/sqlite の公式ミラーを reference/sqlite に置く。既存の指定版を尊重し、未指定なら取得時に確認できる最新の正式リリースタグを一度だけ選ぶ。Git 管理下なら submodule を優先し、未管理なら独立 clone と固定 SHA でよい。既存変更を破棄しない。

初期対象は macOS arm64、Unix VFS、スレッドセーフ、通常のディスク DB。選定した標準ビルドで有効なコアを対象とし、移植を容易にする OMIT の追加は禁止。パーサー、プランナー、VDBE、テーブルと索引、Pager、キャッシュ、Rollback Journal、WAL、ロック、復旧、外部キー、トリガーを含む。Go から open、prepare、bind、step、column、reset、finalize、close 相当を利用できるようにする。

対象外は他 OS 専用処理、FTS、R-Tree、動的拡張ロード、Tcl バインディング、開発用ツール自体の移植、完全なシェル互換、C ABI。既存テストは検証資料として利用する。除外はファイル名だけで判定しない。

## Goal 1 確定欄

状態 DRAFT

版、SHA、Source ID、ビルド構成、対象台帳、除外根拠、テスト一覧、比較規則、固定内容のハッシュ一覧への相対パスを追記し、準備検証後に FROZEN とする。自己参照ハッシュは作らない。Goal 2 では変更禁止。

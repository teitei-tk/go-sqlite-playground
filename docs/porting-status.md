# SQLite 移植状況

Goal 1 未着手。作業の再開点は [PROGRESS.md](../PROGRESS.md)、対象の定義は [SCOPE.md](../SCOPE.md) を参照する。下表は機能別の作業メモ。Goal 1 で原典から作成する固定台帳を分母とし、集計には `make progress` を使う。[対応表](source-mapping.md)と[差異](deviations.md)は実装に合わせて更新する。

## 参照版

macOS arm64 の比較基準は未確定。Goal 1 で `reference.lock` に正式版を固定し、[ビルド記録](build-profile.md)に再現手順を残す。

### 事前調査の履歴

以下はローカルの `../../sqlite/sqlite` で対応表の候補を調査した際の記録。Goal 1 の版選定や検証には使用しない。

- Git ミラーの[調査コミット](https://github.com/sqlite/sqlite/tree/5ee6da8cd98421bcd16551a319184ebc12ee84e3) は `5ee6da8cd98421bcd16551a319184ebc12ee84e3`。
- `VERSION` は `3.56.0`、`manifest.uuid` は `b56f868b82d0fca545f131d184191585530cc3462623f63c1d577848df2f1106`。

## 機能別メモ

| 機能 | 主な原典 | 状態 | テスト・残件 |
|---|---|---|---|
| 基本型・数値・ハッシュ | sqliteInt.h, util.c, hash.c | NOT_STARTED | Varint の境界値 |
| Unix VFS・ロック・スレッド安全性 | os.c, os_unix.c, mutex.c | NOT_STARTED | プロセス間競合 |
| ページキャッシュ | pcache.c, pcache1.c | NOT_STARTED | 参照と追い出し |
| Pager・トランザクション・Rollback Journal | pager.c | NOT_STARTED | コミット途中の復旧 |
| WAL | wal.c | NOT_STARTED | 読み取りとチェックポイント |
| B-Tree・インデックス | btreeInt.h, btree.c | NOT_STARTED | 分割と再平衡 |
| 値・レコード・ソート | vdbemem.c, vdbeaux.c, vdbesort.c | NOT_STARTED | 型変換と相互読み書き |
| VDBE・命令生成 | vdbe.c, vdbeaux.c | NOT_STARTED | 命令と実行状態 |
| 字句解析・構文解析・準備 | tokenize.c, parse.y, prepare.c | NOT_STARTED | 文法と構文エラー |
| プランナー・コード生成 | where.c, wherecode.c, expr.c | NOT_STARTED | アクセスパス選択 |
| スキーマ・SQL 文 | build.c, select.c, insert.c, update.c, delete.c | NOT_STARTED | SQL 差分 |
| 外部キー・トリガー | fkey.c, trigger.c | NOT_STARTED | 制約違反とロールバック |
| 公開 API | main.c, vdbeapi.c | NOT_STARTED | 接続と結果コード |
| Windows VFS、FTS3/4/5、R-Tree、動的拡張ロード | os_win.c, ext/fts3, ext/fts5, ext/rtree, loadext.c | EXCLUDED | SCOPE.md の対象外 |
| Tcl バインディング、シェル完全互換 | tclsqlite.c, shell.c.in | EXCLUDED | DB エンジンの範囲外 |

表にない機能は範囲未判定とし、暗黙に除外しない。Goal 1 で SCOPE.md に従い分類し、除外根拠を固定台帳に残す。Goal 2 では範囲を変更しない。

## 更新ルール

| 状態 | 判定 |
|---|---|
| NOT_STARTED | 未着手 |
| IN_PROGRESS | 調査または実装中 |
| PARTIAL | 一部が動作する。未対応の分岐・暫定処理を列挙する |
| IMPLEMENTED | 対象を実装済み。比較検証が残る |
| VERIFIED | [受け入れ条件](../ACCEPTANCE.md)に沿った対象のテストと原典比較が成功し、根拠を記録済み |
| BLOCKED | 続行できない理由と再開条件を記録済み |
| EXCLUDED | 理由を明記して対象から除外 |

機能の一部だけが進んだ場合は行を分割するか、対応表に個別の状態を残す。テスト欄にコマンドまたはテスト名、結果、残件、次の作業を記録する。基準や実装が変わったら影響範囲の検証状態を見直す。

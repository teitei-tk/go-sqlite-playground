# SQLite 原典と Go の対応表

[調査履歴と状態の定義](porting-status.md)に従う。以下は事前調査版で確認した主要な入口の抜粋。Goal 1 で正式版と再照合する。固定台帳とは別に管理し、進捗集計の分母には使わない。Go 側はすべて予定で、パスは `internal/sqlite/` からの相対表記。

検証 ID と証拠へのリンクを記録し、実装時に実際のファイル名とシンボル名に更新する。分割・統合した場合は対応先をすべて示し、意味のある変更は[差異](deviations.md)の ID にリンクする。

| 原典 | C シンボル | Go ファイル案 | Go シンボル案 | 状態 | 差異 | 検証 ID | 証拠 |
|---|---|---|---|---|---|---|---|
| `src/sqliteInt.h` | `sqlite3` | `sqlite_int.go` | `sqlite3` | NOT_STARTED | — | — | — |
| `src/sqliteInt.h` | `Parse` | `sqlite_int.go` | `Parse` | NOT_STARTED | — | — | — |
| `src/util.c` | `sqlite3GetVarint` | `util.go` | `sqlite3GetVarint` | NOT_STARTED | — | — | — |
| `src/util.c` | `sqlite3PutVarint` | `util.go` | `sqlite3PutVarint` | NOT_STARTED | — | — | — |
| `src/hash.c` | `sqlite3HashInsert` | `hash.go` | `sqlite3HashInsert` | NOT_STARTED | — | — | — |
| `src/os.c` | `sqlite3OsRead` | `os.go` | `sqlite3OsRead` | NOT_STARTED | — | — | — |
| `src/os.c` | `sqlite3OsSync` | `os.go` | `sqlite3OsSync` | NOT_STARTED | — | — | — |
| `src/os_unix.c` | `unixLock` | `os_unix.go` | `unixLock` | NOT_STARTED | — | — | — |
| `src/os_unix.c` | `unixUnlock` | `os_unix.go` | `unixUnlock` | NOT_STARTED | — | — | — |
| `src/mutex.c` | `sqlite3MutexInit` | `mutex.go` | `sqlite3MutexInit` | NOT_STARTED | — | — | — |
| `src/pcache.c` | `sqlite3PcacheFetch` | `pcache.go` | `sqlite3PcacheFetch` | NOT_STARTED | — | — | — |
| `src/pcache.c` | `sqlite3PcacheRelease` | `pcache.go` | `sqlite3PcacheRelease` | NOT_STARTED | — | — | — |
| `src/pcache1.c` | `pcache1Fetch` | `pcache1.go` | `pcache1Fetch` | NOT_STARTED | — | — | — |
| `src/pager.c` | `Pager` | `pager.go` | `Pager` | NOT_STARTED | — | — | — |
| `src/pager.c` | `sqlite3PagerGet` | `pager.go` | `sqlite3PagerGet` | NOT_STARTED | — | — | — |
| `src/pager.c` | `sqlite3PagerWrite` | `pager.go` | `sqlite3PagerWrite` | NOT_STARTED | — | — | — |
| `src/pager.c` | `sqlite3PagerUnref` | `pager.go` | `sqlite3PagerUnref` | NOT_STARTED | — | — | — |
| `src/pager.c` | `sqlite3PagerCommitPhaseOne` | `pager.go` | `sqlite3PagerCommitPhaseOne` | NOT_STARTED | — | — | — |
| `src/pager.c` | `sqlite3PagerCommitPhaseTwo` | `pager.go` | `sqlite3PagerCommitPhaseTwo` | NOT_STARTED | — | — | — |
| `src/pager.c` | `sqlite3PagerRollback` | `pager.go` | `sqlite3PagerRollback` | NOT_STARTED | — | — | — |
| `src/wal.c` | `sqlite3WalFrames` | `wal.go` | `sqlite3WalFrames` | NOT_STARTED | — | — | — |
| `src/wal.c` | `sqlite3WalCheckpoint` | `wal.go` | `sqlite3WalCheckpoint` | NOT_STARTED | — | — | — |
| `src/btreeInt.h` | `Btree` | `btree_int.go` | `Btree` | NOT_STARTED | — | — | — |
| `src/btreeInt.h` | `BtShared` | `btree_int.go` | `BtShared` | NOT_STARTED | — | — | — |
| `src/btreeInt.h` | `MemPage` | `btree_int.go` | `MemPage` | NOT_STARTED | — | — | — |
| `src/btreeInt.h` | `BtCursor` | `btree_int.go` | `BtCursor` | NOT_STARTED | — | — | — |
| `src/btree.c` | `sqlite3BtreeTableMoveto` | `btree.go` | `sqlite3BtreeTableMoveto` | NOT_STARTED | — | — | — |
| `src/btree.c` | `sqlite3BtreeInsert` | `btree.go` | `sqlite3BtreeInsert` | NOT_STARTED | — | — | — |
| `src/btree.c` | `balance_nonroot` | `btree.go` | `balance_nonroot` | NOT_STARTED | — | — | — |
| `src/vdbeInt.h` | `Vdbe` | `vdbe_int.go` | `Vdbe` | NOT_STARTED | — | — | — |
| `src/vdbe.h` | `Mem` | `vdbe.go` | `Mem` | NOT_STARTED | — | — | — |
| `src/vdbemem.c` | `sqlite3VdbeMemSetStr` | `vdbemem.go` | `sqlite3VdbeMemSetStr` | NOT_STARTED | — | — | — |
| `src/vdbeaux.c` | `sqlite3VdbeAddOp3` | `vdbe_aux.go` | `sqlite3VdbeAddOp3` | NOT_STARTED | — | — | — |
| `src/vdbeaux.c` | `sqlite3VdbeSerialGet` | `vdbe_aux.go` | `sqlite3VdbeSerialGet` | NOT_STARTED | — | — | — |
| `src/vdbesort.c` | `sqlite3VdbeSorterWrite` | `vdbesort.go` | `sqlite3VdbeSorterWrite` | NOT_STARTED | — | — | — |
| `src/vdbe.c` | `sqlite3VdbeExec` | `vdbe.go` | `sqlite3VdbeExec` | NOT_STARTED | — | — | — |
| `src/tokenize.c` | `sqlite3GetToken` | `tokenize.go` | `sqlite3GetToken` | NOT_STARTED | — | — | — |
| `src/tokenize.c` | `sqlite3RunParser` | `tokenize.go` | `sqlite3RunParser` | NOT_STARTED | — | — | — |
| `src/prepare.c` | `sqlite3Prepare` | `prepare.go` | `sqlite3Prepare` | NOT_STARTED | — | — | — |
| `src/where.c` | `sqlite3WhereBegin` | `where.go` | `sqlite3WhereBegin` | NOT_STARTED | — | — | — |
| `src/wherecode.c` | `sqlite3WhereCodeOneLoopStart` | `wherecode.go` | `sqlite3WhereCodeOneLoopStart` | NOT_STARTED | — | — | — |
| `src/expr.c` | `sqlite3ExprCode` | `expr.go` | `sqlite3ExprCode` | NOT_STARTED | — | — | — |
| `src/build.c` | `sqlite3StartTable` | `build.go` | `sqlite3StartTable` | NOT_STARTED | — | — | — |
| `src/select.c` | `sqlite3Select` | `select.go` | `sqlite3Select` | NOT_STARTED | — | — | — |
| `src/insert.c` | `sqlite3Insert` | `insert.go` | `sqlite3Insert` | NOT_STARTED | — | — | — |
| `src/update.c` | `sqlite3Update` | `update.go` | `sqlite3Update` | NOT_STARTED | — | — | — |
| `src/delete.c` | `sqlite3DeleteFrom` | `delete.go` | `sqlite3DeleteFrom` | NOT_STARTED | — | — | — |
| `src/fkey.c` | `sqlite3FkCheck` | `fkey.go` | `sqlite3FkCheck` | NOT_STARTED | — | — | — |
| `src/trigger.c` | `sqlite3CodeRowTrigger` | `trigger.go` | `sqlite3CodeRowTrigger` | NOT_STARTED | — | — | — |
| `src/main.c` | `sqlite3_open` | `main.go` | `sqlite3_open` | NOT_STARTED | — | — | — |
| `src/vdbeapi.c` | `sqlite3_step` | `vdbe_api.go` | `sqlite3_step` | NOT_STARTED | — | — | — |

`Mem` は `src/vdbe.h` で定義された `struct sqlite3_value` の別名。フィールドの定義は `src/vdbeInt.h` にある。

## 生成コード

原典の `main.mk` にある生成規則を起点にする。下表は主な入力と生成ツールの対応で、Go 側の生成処理は未着手。実装時に再生成コマンドと生成先を追記する。

| C 版の生成物 | 主な入力・生成ツール | Go 生成先案 |
|---|---|---|
| `parse.c`, `parse.h` | `src/parse.y`, Lemon (`tool/lemon.c`, `tool/lempar.c`) | `parse_generated.go` |
| `opcodes.h` | `parse.h`, `src/vdbe.c`, `tool/mkopcodeh.tcl` | `opcodes_generated.go` |
| `opcodes.c` | `opcodes.h`, `tool/mkopcodec.tcl` | `opcode_names_generated.go` |
| `keywordhash.h` | `tool/mkkeywordhash.c` | `keywordhash_generated.go` |
| `pragma.h` | `tool/mkpragmatab.tcl` | `pragma_generated.go` |
| `sqlite3.h` | `src/sqlite.h.in`, `VERSION`, `manifest`, `tool/mksqlite3h.tcl` | `sqlite_generated.go` |

# バックエンドエンジニア学習ロードマップ

## 目次

- [Phase 1：バックエンドの基礎を理解する](#phase-1バックエンドの基礎を理解する)
  - [Step 1. OS・ネットワーク・プロセス](#step-1-osネットワークプロセス)
  - [Step 2. HTTP・API・バックエンド実装](#step-2-httpapiバックエンド実装)
- [Phase 2：DBを深く理解する](#phase-2dbを深く理解する)
  - [Step 3. DB設計・SQL](#step-3-db設計sql)
  - [Step 4. DB内部構造・パフォーマンス](#step-4-db内部構造パフォーマンス)
  - [Step 5. トランザクション・同時実行制御](#step-5-トランザクション同時実行制御)
- [Phase 3：非同期処理・分散システムを理解する](#phase-3非同期処理分散システムを理解する)
  - [Step 6. キャッシュ・Redis](#step-6-キャッシュredis)
  - [Step 7. Job・Worker・Queue・バッチ](#step-7-jobworkerqueueバッチ)
  - [Step 8. 分散システム・障害対策](#step-8-分散システム障害対策)
- [Phase 4：インフラ・アーキテクチャ設計](#phase-4インフラアーキテクチャ設計)
  - [Step 9. インフラ・監視・運用](#step-9-インフラ監視運用)
  - [Step 10. システムアーキテクチャ設計](#step-10-システムアーキテクチャ設計)
- [学習の優先度](#学習の優先度)
- [関連ドキュメント](#関連ドキュメント)
  - [全体像](#全体像)
  - [Step 1. OS・ネットワーク・プロセス](#step-1-osネットワークプロセス-1)
  - [Step 2. HTTP・API・バックエンド実装](#step-2-httpapiバックエンド実装-1)
  - [Step 3. DB設計・SQL](#step-3-db設計sql-1)
  - [Step 4. DB内部構造・パフォーマンス](#step-4-db内部構造パフォーマンス-1)
  - [Step 5. トランザクション・同時実行制御](#step-5-トランザクション同時実行制御-1)
  - [Step 6. キャッシュ・Redis](#step-6-キャッシュredis-1)
  - [Step 7. Job・Worker・Queue・バッチ](#step-7-jobworkerqueueバッチ-1)
  - [Step 8. 分散システム・障害対策](#step-8-分散システム障害対策-1)
  - [Step 9. インフラ・監視・運用](#step-9-インフラ監視運用-1)
  - [Step 10. システムアーキテクチャ設計](#step-10-システムアーキテクチャ設計-1)

---

バックエンドエンジニアとして、**DBの内部構造を理解し、Job・Worker・Queueなどを組み合わせたアーキテクチャを自分で設計できること**を最終目標として、各ステップで何を理解するべきか整理します。

今回は実装方法には踏み込まず、学習の全体像と理解すべき概念に絞ります。

## Phase 1：バックエンドの基礎を理解する

### Step 1. OS・ネットワーク・プロセス

**目的：プログラムがどのような仕組みで動き、通信するのか理解する。**

| 学習項目 | 理解すべきこと |
|---|---|
| OS | OSの役割とアプリケーションとの関係 |
| プロセス | プログラムが実行される仕組み、プロセスのメモリ構造 |
| スレッド | プロセスとの違い、並行処理・並列処理 |
| CPU・メモリ | プログラムがCPUとメモリをどう使用するか |
| ファイルI/O | ファイルの読み書きとOSの役割 |
| TCP/IP | ネットワーク通信の基本的な仕組み |
| IP・ポート | 通信相手と通信先プログラムの特定方法 |
| ソケット | プロセス間でネットワーク通信する仕組み |
| DNS | ドメイン名からIPアドレスを解決する仕組み |

**到達目標：** APIサーバーがOS上で起動し、クライアントから通信を受け付けるまでを説明できる。

### Step 2. HTTP・API・バックエンド実装

**目的：APIがリクエストを受け取り、処理結果を返す仕組みを理解する。**

| 学習項目 | 理解すべきこと |
|---|---|
| HTTP・HTTPS | リクエスト・レスポンス・TLS |
| REST API | HTTPメソッド・ステータスコード・リソース設計 |
| Node.js | イベントループ・非同期I/O・Promise |
| NestJS | Controller・Service・Module・DI |
| アーキテクチャ | レイヤード・DDD・依存関係 |
| 認証・認可 | Cookie・Session・JWT・アクセス制御 |
| API設計 | バリデーション・例外処理・ページネーション |
| APIセキュリティ | SQLインジェクション・入力検証・レート制限 |

**到達目標：** APIがリクエストを受け取ってからDB処理を行い、レスポンスを返すまでの流れを説明できる。

---

## Phase 2：DBを深く理解する

ここは今回のロードマップで特に重要な領域です。

### Step 3. DB設計・SQL

**目的：データを適切にモデリングし、整合性のあるDB設計ができるようになる。**

| 学習項目 | 理解すべきこと |
|---|---|
| RDBの基礎 | テーブル・行・列・リレーション |
| データモデリング | エンティティ・属性・関係・ER図 |
| 正規化 | 第1〜第3正規形・関数従属性 |
| キー | 主キー・外部キー・候補キー・複合キー |
| 制約 | UNIQUE・CHECK・NOT NULL・FK |
| SQL | SELECT・INSERT・UPDATE・DELETE |
| JOIN | INNER・LEFTなどの結合 |
| 集約・応用SQL | GROUP BY・サブクエリ・CTE・ウィンドウ関数 |

**到達目標：** 業務要件をもとにDBを設計し、データの不整合を防ぐための制約を適切に設定できる。

### Step 4. DB内部構造・パフォーマンス

**目的：DBの内部で何が起きているかを理解し、性能を改善できるようになる。**

| 学習項目 | 理解すべきこと |
|---|---|
| ストレージ構造 | データがディスクに保存される仕組み |
| ページ・行 | PostgreSQLのページとタプルの構造 |
| B-tree | インデックスの木構造と探索の仕組み |
| インデックス設計 | 単一・複合・部分・カバリングインデックス |
| 実行計画 | Seq Scan・Index Scan・Join方式 |
| クエリ最適化 | 統計情報・選択性・コスト推定 |
| WAL | 更新ログとクラッシュリカバリ |
| VACUUM | 不要な行バージョンの回収 |
| キャッシュ | Shared Buffers・OSページキャッシュ |

**到達目標：** SQLが遅い理由を実行計画やデータ構造から分析し、改善できる。

### Step 5. トランザクション・同時実行制御

**目的：複数の処理が同時に実行されても、データの整合性を保証できるようになる。**

| 学習項目 | 理解すべきこと |
|---|---|
| トランザクション | 複数のDB操作を1つの処理単位にする仕組み |
| ACID | 原子性・一貫性・独立性・永続性 |
| 分離レベル | Read Committed・Repeatable Read・Serializableなど |
| MVCC | 複数の行バージョンを用いる同時実行制御 |
| ロック | 行ロック・テーブルロックと競合 |
| 悲観ロック | 更新時の競合をロックで制御する方法 |
| 楽観ロック | バージョン番号などで競合を検知する方法 |
| デッドロック | 複数処理が互いのロックを待つ状態 |
| 同時更新 | Lost Updateや二重処理を防止する設計 |

**到達目標：** 同じ在庫や請求データに複数の処理が同時アクセスしても、不整合を防ぐ設計ができる。

---

## Phase 3：非同期処理・分散システムを理解する

### Step 6. キャッシュ・Redis

**目的：DBへの負荷を抑え、データを高速に処理する仕組みを理解する。**

| 学習項目 | 理解すべきこと |
|---|---|
| キャッシュ | キャッシュの役割とDBとの違い |
| Redis | インメモリDBの特徴と用途 |
| データ構造 | String・Hash・List・Set・Sorted Set |
| TTL | データの有効期限と自動削除 |
| キャッシュ戦略 | Cache Aside・Write Throughなど |
| 整合性 | DB更新時のキャッシュ無効化 |
| Redis運用 | 永続化・メモリ管理・障害時の挙動 |

**到達目標：** どのデータをRedisに保存し、どのデータをPostgreSQLで管理するべきか判断できる。

### Step 7. Job・Worker・Queue・バッチ

**目的：同期処理・非同期処理・定期処理を適切に設計できるようになる。**

| 学習項目 | 理解すべきこと |
|---|---|
| 同期・非同期 | APIで処理を待つ場合と切り離す場合の違い |
| Job | 処理単位の定義・入力・実行結果 |
| Worker | Jobを実行するプロセスの役割 |
| Queue | Jobを蓄積し、Workerへ渡す仕組み |
| Scheduler | 指定時刻・一定周期でJobを起動する仕組み |
| Batch | 大量データをまとめて処理する仕組み |
| 並列実行 | Worker数・Concurrency・処理能力 |
| Retry | 失敗時の再実行・回数・間隔 |
| Job状態 | 待機・実行中・成功・失敗の管理 |
| Queue設計 | 優先順位・滞留・処理順序・バックプレッシャー |

**到達目標：** APIとWorkerの責務を分離し、Queueを用いて非同期処理を構築できる。

基本構造は以下の通りです。

```mermaid
flowchart TD
    A[Client] --> B[API]
    B --> C[Queue]
    C --> D[Worker]
    D --> E[(PostgreSQL)]
    D --> F[外部API]
    G[Scheduler] --> C
```

### Step 8. 分散システム・障害対策

**目的：複数のプロセスやサービスに処理が分散しても、安全に動作するシステムを設計する。**

| 学習項目 | 理解すべきこと |
|---|---|
| 分散システム | 複数プロセス・複数サーバーによる処理 |
| 障害モデル | 通信失敗・タイムアウト・部分障害 |
| 冪等性 | 同じ処理を複数回実行しても結果が重複しない設計 |
| Retry | 指数バックオフ・ジッター |
| Dead Letter Queue | 再試行しても失敗するJobの扱い |
| メッセージ配送保証 | At-most-once・At-least-onceなど |
| Transactional Outbox | DB更新とイベント発行の不整合を防ぐ設計 |
| イベント駆動 | イベントの発行・購読・疎結合 |
| 結果整合性 | 処理の完了まで一時的な不一致を許容する設計 |
| Saga | 複数サービスにまたがる処理の整合性管理 |

**到達目標：** Worker停止・ネットワーク障害・Jobの重複実行が発生しても、安全に復旧できる仕組みを設計できる。

---

## Phase 4：インフラ・アーキテクチャ設計

### Step 9. インフラ・監視・運用

**目的：開発したバックエンドを安定稼働させ、障害を発見・復旧できるようになる。**

| 学習項目 | 理解すべきこと |
|---|---|
| Docker | Image・Container・Volume・Network |
| Docker Compose | 複数サービスの起動・管理 |
| Linux | プロセス管理・権限・ログ・リソース |
| クラウド | VPS・AWS・マネージドサービス |
| ロードバランサー | 複数サーバーへのリクエスト分散 |
| スケーリング | 垂直・水平スケーリング |
| ログ | 構造化ログ・リクエストID |
| メトリクス | CPU・メモリ・レイテンシ・エラー率 |
| トレーシング | 複数サービス間の処理追跡 |
| DB運用 | バックアップ・リストア・レプリケーション |
| 障害対応 | ヘルスチェック・アラート・復旧手順 |

**到達目標：** API・Worker・DB・Redisを安定稼働させ、障害原因を調査できる。

### Step 10. システムアーキテクチャ設計

**目的：要件をもとにシステムの構成を決定し、採用理由を説明できるようになる。**

| 学習項目 | 理解すべきこと |
|---|---|
| 非機能要件 | 性能・可用性・拡張性・保守性 |
| レイヤード | 責務の分離と依存関係 |
| DDD | ドメインモデル・境界づけられたコンテキスト |
| モジュラーモノリス | 単一アプリケーション内でのモジュール分離 |
| マイクロサービス | サービス分割と通信・運用上の課題 |
| CQRS | 読み取りと書き込みの責務分離 |
| イベント駆動 | イベントを中心としたシステム連携 |
| データアーキテクチャ | DBの分割・レプリカ・シャーディング |
| 性能設計 | リクエスト量・処理時間・スループット |
| 技術選定 | 整合性・開発コスト・運用コストの比較 |

**到達目標：** 要件や負荷、障害時の挙動を踏まえ、API・DB・Queue・Workerなどの構成を自分で設計できる。

---

## 学習の優先度

今回の目標に対して、特に重要なステップを整理すると以下の通りです。

| 優先度 | Step | 理由 |
|---|---|---|
| 最優先 | 3. DB設計・SQL | データ構造と整合性の土台 |
| 最優先 | 4. DB内部構造 | 性能問題を分析するため |
| 最優先 | 5. トランザクション | 並行処理を安全に実装するため |
| 最優先 | 7. Job・Worker・Queue | 非同期アーキテクチャ設計の中心 |
| 最優先 | 8. 分散システム | 障害や重複実行に強い設計のため |
| 重要 | 1・2・6・9 | 上記を支える基礎・技術・運用知識 |
| 集大成 | 10. アーキテクチャ設計 | 各分野の知識を統合して設計判断するため |

学習はStep 1から順番に進め、基礎を固めたうえで重要分野を深く掘り下げることをおすすめします。

最終的には、例えば「1日100万件の請求処理を安全に行う」という要件を与えられたときに、**DB構造・トランザクション・Queue・Worker数・障害対策まで一貫して設計できること**を目指すロードマップです。

---

## 関連ドキュメント

各ステップの理解を深めるための参考資料です。公式ドキュメントを中心に、学習内容と対応させて整理しています。

### 全体像

- [Backend Developer Roadmap（roadmap.sh）](https://roadmap.sh/backend) — バックエンド開発の学習分野と全体像。

### Step 1. OS・ネットワーク・プロセス

- [Linux man-pages（man7.org）](https://man7.org/linux/man-pages/) — プロセス、スレッド、ソケット、ファイルI/OなどのLinuxシステムAPI。
- [How the web works（MDN・日本語）](https://developer.mozilla.org/ja/docs/Learn_web_development/Getting_started/Web_standards/How_the_web_works) — DNS・TCP/IP・HTTPによる通信の基本。

### Step 2. HTTP・API・バックエンド実装

- [HTTP の概要（MDN・日本語）](https://developer.mozilla.org/ja/docs/Web/HTTP/Guides/Overview) — HTTPの仕組み、リクエスト・レスポンス。
- [The Node.js Event Loop（Node.js）](https://nodejs.org/learn/asynchronous-work/event-loop-timers-and-nexttick) — イベントループと非同期処理。
- [NestJS Documentation](https://docs.nestjs.com/) — Controller、Provider、Module、DI、API開発の基礎。

### Step 3. DB設計・SQL

- [PostgreSQL Tutorial](https://www.postgresql.org/docs/current/tutorial.html) — RDBとSQLの基本。
- [PostgreSQL Constraints](https://www.postgresql.org/docs/current/ddl-constraints.html) — 主キー、外部キー、UNIQUE、CHECKなどの制約。

### Step 4. DB内部構造・パフォーマンス

- [PostgreSQL Database Physical Storage](https://www.postgresql.org/docs/current/storage.html) — データの物理的な保存構造。
- [PostgreSQL B-Tree Indexes](https://www.postgresql.org/docs/current/btree.html) — B-treeインデックスの内部構造。
- [PostgreSQL Using EXPLAIN](https://www.postgresql.org/docs/current/using-explain.html) — SQLの実行計画と性能分析。

### Step 5. トランザクション・同時実行制御

- [PostgreSQL Concurrency Control](https://www.postgresql.org/docs/current/mvcc.html) — MVCC、トランザクション分離レベル、ロック。
- [PostgreSQL SET TRANSACTION](https://www.postgresql.org/docs/current/sql-set-transaction.html) — トランザクションの設定と分離レベル。

### Step 6. キャッシュ・Redis

- [Redis Data Types](https://redis.io/docs/latest/develop/data-types/) — Redisのデータ構造と使い分け。
- [Redis Documentation](https://redis.io/docs/latest/) — TTL、永続化、キャッシュなどRedis全般。

### Step 7. Job・Worker・Queue・バッチ

- [NestJS Queues](https://docs.nestjs.com/techniques/queues) — NestJSでのQueue・Workerの実装。
- [BullMQ Documentation](https://docs.bullmq.io/) — Job、Worker、Retry、Scheduler、Concurrencyなど。

### Step 8. 分散システム・障害対策

- [Transactional Outbox Pattern（AWS・日本語）](https://docs.aws.amazon.com/ja_jp/prescriptive-guidance/latest/cloud-design-patterns/transactional-outbox.html) — DB更新とイベント発行の整合性確保。
- [Saga Patterns（AWS）](https://docs.aws.amazon.com/prescriptive-guidance/latest/cloud-design-patterns/saga-patterns.html) — 分散した処理の整合性管理と失敗時の補償処理。

### Step 9. インフラ・監視・運用

- [Docker Compose](https://docs.docker.com/compose/) — 複数コンテナの構成・管理。
- [OpenTelemetry Concepts](https://opentelemetry.io/docs/concepts/) — ログ、メトリクス、トレースによる可観測性。

### Step 10. システムアーキテクチャ設計

- [AWS Cloud Design Patterns](https://docs.aws.amazon.com/prescriptive-guidance/latest/cloud-design-patterns/introduction.html) — 分散システムの設計パターン。
- [roadmap.sh Software Architect](https://roadmap.sh/software-architect) — アーキテクチャ設計で扱う学習領域。

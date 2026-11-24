# バックエンドエンジニア学習ロードマップ

> **目標**：DBの内部構造を理解し、Job・Worker・Queueを使った非同期処理や、障害に強いバックエンドのアーキテクチャを設計できるようになる。
>
> 対象：バックエンドの基礎から順番に学びつつ、**DB**と**非同期処理・分散システム**を特に深掘りしたいエンジニア。

## 目次

1. [学習の方針・全体像](#1-学習の方針全体像)
2. [ステップ1〜2：OS・ネットワーク・APIの基礎](#2-ステップ12osネットワークapiの基礎)
3. [ステップ3〜5：DBを深く理解する](#3-ステップ35dbを深く理解する)
4. [ステップ6〜8：Redis・非同期処理・分散システム](#4-ステップ68redis非同期処理分散システム)
5. [ステップ9〜10：インフラ・運用・アーキテクチャ設計](#5-ステップ910インフラ運用アーキテクチャ設計)
6. [ハンズオン：注文・請求・通知システム](#6-ハンズオン注文請求通知システム)
7. [最終的に目指すエンジニア像](#7-最終的に目指すエンジニア像)
8. [学習順序と優先順位](#8-学習順序と優先順位)
9. [関連ドキュメント](#9-関連ドキュメント)

---

## 1. 学習の方針・全体像

単にNestJSなどのフレームワークを使えるだけではなく、次のような設計判断ができることを目標にする。

- **なぜそのアーキテクチャを選ぶのか**説明できる。
- **DBの整合性をどう保証するか**設計できる。
- **障害が発生しても処理を継続・復旧できるか**考えられる。
- **同期API・非同期Queue・バッチ**の使い分けができる。
- **性能・信頼性・保守性・運用コスト**のトレードオフを説明できる。

### 1.1 10ステップの全体像

| ステップ | 分野 | 主な学習内容 | 優先度 |
|---|---|---|---|
| 1 | OS・ネットワーク・プロセス | プログラムが実行・通信する仕組み | 基礎 |
| 2 | HTTP・API・バックエンド実装 | リクエスト処理とAPI設計 | 基礎 |
| 3 | DB設計・SQL | データモデリング・整合性・SQL | **重点** |
| 4 | DB内部構造・パフォーマンス | インデックス・実行計画・ストレージ | **重点** |
| 5 | トランザクション・同時実行制御 | ACID・MVCC・ロック・排他制御 | **重点** |
| 6 | キャッシュ・Redis | 高速化・データ保持・整合性 | 応用 |
| 7 | Job・Worker・Queue・バッチ | 非同期処理・定期処理・並列処理 | **重点** |
| 8 | 分散システム・障害対策 | 再試行・冪等性・Outbox・イベント駆動 | **重点** |
| 9 | インフラ・監視・運用 | Docker・ログ・メトリクス・バックアップ | 応用 |
| 10 | システムアーキテクチャ設計 | 負荷・信頼性・保守性に応じた技術選定 | 総合 |

### 1.2 ロードマップ図

```mermaid
flowchart TD
    S1["Step 1：OS・ネットワーク・プロセス"]
    S2["Step 2：HTTP・API・バックエンド実装"]
    S3["Step 3：DB設計・SQL"]
    S4["Step 4：DB内部構造・パフォーマンス"]
    S5["Step 5：トランザクション・同時実行制御"]
    S6["Step 6：キャッシュ・Redis"]
    S7["Step 7：Job・Worker・Queue・バッチ"]
    S8["Step 8：分散システム・障害対策"]
    S9["Step 9：インフラ・監視・運用"]
    S10["Step 10：システムアーキテクチャ設計"]

    S1 --> S2 --> S3 --> S4 --> S5 --> S6 --> S7 --> S8 --> S9 --> S10

    classDef focus fill:#fff2cc,stroke:#a67c00,color:#222;
    class S3,S4,S5,S7,S8 focus;
```

> **この順番にする理由**：後半の非同期処理・分散システムを安全に設計するには、前半のプロセス、通信、DB、トランザクションの知識が必要だから。特に**Step 3〜5（DB）**と**Step 7〜8（非同期処理・分散システム）**を重点的に学ぶ。

---

## 2. ステップ1〜2：OS・ネットワーク・APIの基礎

プログラムがOS上でどのように動き、リクエストがどの経路で処理されるのかを理解する。

### Step 1：OS・ネットワーク・プロセス

| 分野 | 学習内容 |
|---|---|
| OS | プロセス、スレッド、メモリ、ファイルI/O |
| ネットワーク | TCP/IP、DNS、ポート、ソケット |
| 実行の仕組み | OSによるスケジューリング、複数プロセスの実行 |

**押さえるポイント**

- プロセスとスレッドは何が違うか。
- プログラムと実行中のプロセスは何が違うか。
- `localhost`、IPアドレス、ポートはどのように関係するか。
- APIサーバーが「ポートで待ち受ける」とはどういうことか。

### Step 2：HTTP・API・バックエンド実装

| 分野 | 学習内容 |
|---|---|
| HTTP | リクエスト、レスポンス、HTTPS |
| Node.js | イベントループ、非同期I/O |
| API | REST、エラー処理、認証、認可 |
| 設計 | レイヤードアーキテクチャ、DDD、依存性注入 |

**押さえるポイント**

- ブラウザやクライアントからAPIまで、通信はどう流れるか。
- APIにリクエストが来た後、どのコードが実行されるか。
- APIの処理でDBアクセスや外部HTTP通信が発生した場合、何が待機するか。
- Controller、UseCase（Application Service）、Repositoryなどの責務を分ける理由は何か。

### 基本的なリクエスト処理の図

```mermaid
flowchart LR
    C["ブラウザ / クライアント"] -->|HTTPリクエスト| API["APIサーバー / NestJS"]
    API -->|UseCaseを実行| APP["アプリケーション層"]
    APP -->|Repository経由| DB[("PostgreSQL")]
    DB --> APP --> API -->|HTTPレスポンス| C
```

**到達目標**：APIが受け付けたリクエストが、どのプロセスで実行され、DBまでどう到達するかを説明できる。

---

## 3. ステップ3〜5：DBを深く理解する

特に時間をかけたい領域。**DBの設計 → 内部構造 → 同時実行制御**の順に学ぶ。

### Step 3：DB設計・SQL

**学習内容**

- 正規化（第1〜第3正規形など）、関数従属性
- ER図、エンティティと関連
- 主キー、外部キー、一意制約、CHECK制約
- JOIN、サブクエリ、CTE
- データモデリングと業務ルールの表現

**確認したい問い**

- 注文・注文明細・商品を、なぜ別テーブルにするのか。
- アプリケーション側だけではなくDB制約でも守るべきルールは何か。
- 1対多、多対多の関係をどのように表すか。

### Step 4：DB内部構造・パフォーマンス

**学習内容**

- データの物理的な保存方法
- ページ・行（タプル）の考え方
- B-treeインデックス
- 複合インデックス
- クエリプランナー、実行計画
- `EXPLAIN` / `EXPLAIN ANALYZE`
- WAL（Write-Ahead Log）
- VACUUM / autovacuum

**確認したい問い**

- インデックスで検索が速くなるのはなぜか。
- インデックスがあるのにSeq Scanになるのはなぜか。
- 複合インデックスは列の順序がなぜ重要なのか。
- UPDATE/DELETE後、PostgreSQL内部では何が起こるか。
- WALが障害復旧にどう役立つか。

参考：[PostgreSQL — Using EXPLAIN](https://www.postgresql.org/docs/current/using-explain.html)、[B-Tree Indexes](https://www.postgresql.org/docs/current/btree.html)、[WAL](https://www.postgresql.org/docs/current/wal-intro.html)、[Routine Vacuuming](https://www.postgresql.org/docs/current/routine-vacuuming.html)

### Step 5：トランザクション・同時実行制御

**学習内容**

- ACID特性
- トランザクション分離レベル
- MVCC（Multi-Version Concurrency Control）
- 行ロック、ロック競合
- 楽観ロック・悲観ロック
- デッドロック
- 同時更新時の整合性

**確認したい問い**

- 同じ在庫に2人が同時注文したとき、売り越しをどう防ぐか。
- `SELECT ... FOR UPDATE` が必要になるのはどんな場合か。
- 楽観ロックと悲観ロックは何を基準に選ぶか。
- デッドロックをどう検知・回避・再試行するか。

### トランザクションのイメージ

```mermaid
sequenceDiagram
    participant A as リクエストA
    participant DB as PostgreSQL
    participant B as リクエストB
    A->>DB: トランザクション開始
    A->>DB: 在庫行をロックして更新
    B->>DB: 同じ在庫行を更新要求
    Note over B,DB: Aのロック解放を待つ場合がある
    A->>DB: COMMIT
    DB-->>B: ロック待ち解除
    B->>DB: 最新状態を踏まえて処理
```

※具体的なロック待ち・読み取り結果はSQLとトランザクション分離レベルによって変わる。

**DB分野の到達目標**：

- 「なぜこのSQLが遅いのか」を実行計画から説明・改善できる。
- 「同時に注文されたら在庫はどうなるか」をDBの仕組みから説明し、整合性を保証できる。

参考：[PostgreSQL — Concurrency Control](https://www.postgresql.org/docs/current/mvcc.html)、[Transaction Isolation](https://www.postgresql.org/docs/current/transaction-iso.html)

---

## 4. ステップ6〜8：Redis・非同期処理・分散システム

APIだけで完結しないバックエンドの処理を設計する。

### Step 6：Redis・キャッシュ

**学習内容**

- Redisの主要なデータ構造
- TTL（データの有効期限）
- キャッシュ戦略
- キャッシュの失効・更新
- DBとキャッシュの整合性

**確認したい問い**

- なぜRedisを利用するのか。
- キャッシュが古くなったとき、どう整合性を回復するか。
- DBを正とする場合、Redisには何を保持するべきか。

### Step 7：Job・Worker・Queue・バッチ

**重要な用語**

| 用語 | 意味 |
|---|---|
| Job | 実行する**処理の単位** |
| Worker | Jobを実際に実行する**プロセス（または実行主体）** |
| Queue | 実行待ちのJobを保持・管理する仕組み |
| Scheduler | 指定日時・周期で処理を起動する仕組み |
| Batch | 大量データなどをまとめて処理する方式 |

**学習内容**

- 同期処理と非同期処理の違い
- Jobの投入（enqueue）と取得・実行
- Workerの起動・停止
- 遅延実行と定期実行
- 並列処理と同時実行数の制御
- 処理の失敗・再試行・結果管理

#### 基本的なJob・Worker・Queue構成

```mermaid
flowchart LR
    API["API<br/>処理を依頼"] -->|Jobを登録| Q[("Queue<br/>Jobを保持")]
    Q -->|Jobを取得| W["Worker<br/>Jobを実行"]
    W -->|更新・参照| DB[("PostgreSQL")]
    W -->|必要に応じて呼び出し| EXT["外部API"]
```

**ポイント**：APIはJobを登録して先に応答し、Workerが後からJobを処理できる。APIが必ず処理完了を待つ必要はない（要件による）。

#### 定期実行を含めたイメージ

```mermaid
flowchart TB
    CLI["API / 管理操作"] -->|Job登録| Q[("Queue")]
    S["Scheduler / 定期起動"] -->|Job登録| Q
    Q --> W1["Worker 1"]
    Q --> W2["Worker 2"]
    W1 --> DB[("DB")]
    W2 --> DB
```

**推奨ハンズオン**：NestJS + BullMQ + Redis

- NestJSのQueue機能を使ってJobを登録する。
- WorkerをAPIとは別プロセスで起動する。
- 複数WorkerでJobを処理する。
- Workerを停止・再起動して動作を観察する。

参考：[NestJS — Queues](https://docs.nestjs.com/techniques/queues)、[BullMQ — Workers](https://docs.bullmq.io/guide/workers/)

### Step 8：分散システム・障害対策

**学習内容**

- 冪等性（同じ処理を再実行しても意図しない二重反映をしない性質）
- Retry（再試行）
- 指数バックオフ
- Dead Letter Queue（失敗した処理の退避先）
- Transactional Outbox
- イベント駆動
- 結果整合性
- Saga（複数の処理にまたがる整合性管理パターン）

**確認したい問い**

- Workerが途中で停止した場合、Jobをどう復旧するか。
- 同じJobが2回実行されたとき、二重請求をどう防ぐか。
- DBへの保存に成功し、Queue登録に失敗した場合、どう整合性を保つか。
- 一時的な外部API障害と、永続的に失敗するJobをどう扱うか。

#### Transactional Outboxの考え方

```mermaid
flowchart TD
    API["API"] --> TX["DBトランザクション"]
    TX --> ORD[("注文テーブル")]
    TX --> OUT[("Outboxテーブル")]
    OUT --> PUB["Outbox Publisher<br/>未送信イベントを配送"]
    PUB --> Q[("Queue")]
    Q --> W["Worker"]
    W --> NOTIFY["通知・外部処理"]
```

**ポイント**：注文の保存とOutboxレコードの保存を**同じDBトランザクション**で確定させることで、DB更新とメッセージ配信の二重書き込み問題を緩和する。配送は重複し得るため、Worker側の冪等性も必要。

参考：[AWS — Transactional outbox pattern](https://docs.aws.amazon.com/ja_jp/prescriptive-guidance/latest/cloud-design-patterns/transactional-outbox.html)

**非同期・分散システム分野の到達目標**：Workerが途中停止しても、Jobを安全に再実行し、処理の欠落や重複した業務反映を防げる設計ができる。

---

## 5. ステップ9〜10：インフラ・運用・アーキテクチャ設計

実装したシステムを安定して動かし、要件に合わせて構成を判断する。

### Step 9：インフラ・監視・運用

| 分野 | 学習内容 |
|---|---|
| コンテナ | Docker、Docker Compose |
| インフラ | VPS、AWS、ネットワーク設計 |
| 監視 | ログ、メトリクス、分散トレーシング |
| DB運用 | バックアップ、リストア、レプリケーション、コネクションプール |
| 負荷対策 | スケールアウト、負荷分散、レート制限 |

### Step 10：システムアーキテクチャ設計

| 分野 | 学習内容 |
|---|---|
| アーキテクチャ | モジュラーモノリス、マイクロサービス、CQRS |
| 設計判断 | 可用性、性能、整合性、コストのトレードオフ |
| 処理方式 | 同期API、非同期Queue、バッチの使い分け |

**到達目標**：処理量・信頼性・整合性・開発コストなどの要件を踏まえ、どの処理方式とアーキテクチャを選ぶべきか説明できる。

---

## 6. ハンズオン：注文・請求・通知システム

一つの小規模システムを段階的に作り、DBと非同期処理の両方を実践する。

### 6.1 推奨技術スタック

| 役割 | 技術 |
|---|---|
| Backend | NestJS / TypeScript |
| Database | PostgreSQL |
| Queue / Cache | Redis / BullMQ |
| 実行環境 | Docker Compose |

### 6.2 システム構成図

```mermaid
flowchart TB
    CLIENT["ブラウザ / APIクライアント"] -->|HTTP| API["NestJS API"]
    API -->|注文・請求の登録| DB[("PostgreSQL")]
    API -->|通知Jobを投入| Q[("BullMQ Queue<br/>Redis")]
    Q -->|Jobを取得| W["NestJS Worker"]
    W -->|必要なデータを取得・更新| DB
    W -->|通知リクエスト| EXT["通知サービス（模擬APIでも可）"]
    S["Scheduler"] -->|定期Jobを投入| Q
```

> 注：この図は学習用の基本構成。DB更新とJob投入を必ず一体として保証したい場面では、Step 8で学ぶTransactional Outboxなどを検討する。

### 6.3 第1段階：DB中心のAPIを作る

**やること**

1. 注文・注文明細・在庫テーブルを設計する。
2. APIから注文を登録する。
3. DBトランザクションを使って注文と在庫更新を扱う。
4. 同時に注文してロックや整合性を検証する。
5. `EXPLAIN ANALYZE` でSQLの実行計画を確認する。

**身につくこと**：データモデリング、制約、トランザクション、ロック、クエリ分析。

### 6.4 第2段階：Workerを導入する

**やること**

1. 注文確定後にQueueへ通知Jobを登録する。
2. WorkerがJobを取得して通知処理を実行する。
3. WorkerをAPIとは別プロセスとして起動する。
4. 複数Workerで処理を試す。

**身につくこと**：Job、Queue、Worker、非同期処理、並列処理。

### 6.5 第3段階：障害を再現する

**やること**

1. Workerを処理途中で強制終了する。
2. Jobを意図的に重複投入する。
3. 外部APIの一時的な失敗を再現する。
4. 再試行、冪等性、失敗Jobの扱いを検証する。
5. DB更新後にQueue登録が失敗するケースを検討する。

**身につくこと**：障害復旧、重複防止、整合性、Outboxの必要性。

### 6.6 第4段階：運用を設計する

**やること**

1. Jobの処理時間を記録する。
2. QueueにたまっているJob数を確認する。
3. 遅いSQLを特定して改善する。
4. ログ・メトリクスを収集する。
5. DBバックアップと復元を試す。

**身につくこと**：性能分析、監視、障害対応、運用設計。

---

## 7. 最終的に目指すエンジニア像

次のような問いに対し、自分で設計方針を提示できる状態を目指す。

1. **1万件の請求を処理するとき**、APIで同期実行するべきか、Jobに分割するべきか。
2. **複数Workerが同じレコードを更新するとき**、どう整合性を保証するか。
3. **QueueにJobを登録する直前にサーバーが停止したとき**、どう処理の欠落を防ぐか。
4. **DBに1,000万件のレコードがあるとき**、どう検索を高速化するか。
5. **DBが停止したとき**、どこまでサービスを継続できるか。

これらの問いは、DB、非同期処理、分散システム、運用、アーキテクチャ設計の知識を組み合わせることで判断できる。

---

## 8. 学習順序と優先順位

**最重要ルート**

```mermaid
flowchart LR
    A["OS・通信・APIの基礎"] --> B["DB設計・SQL"]
    B --> C["DB内部構造・実行計画"]
    C --> D["トランザクション・同時実行"]
    D --> E["Redis・Queue・Worker"]
    E --> F["冪等性・再試行・Outbox"]
    F --> G["監視・運用・設計判断"]
```

まずはDBの**「SQL・設計 → 内部構造 → トランザクション」**を深め、その後に**Job・Worker・Queue**へ進むのがおすすめ。

特にトランザクションと同時実行制御は、非同期処理を**安全に**設計するための重要な土台になる。

---

## 9. 関連ドキュメント

このロードマップの内容を学ぶ際に参考になる公式ドキュメント・信頼できる技術資料をまとめる。**対応するStepを併記**しているため、各ステップの学習時に参照できる。

### 9.1 全体の学習ロードマップ（Step 1〜10）

- [roadmap.sh — Backend Developer](https://roadmap.sh/backend) — バックエンド開発で扱う技術分野の全体像。
- [roadmap.sh — Backend Projects](https://roadmap.sh/backend/projects) — 学習内容を実践するためのプロジェクト例。

### 9.2 OS・通信・API・Node.js（Step 1〜2）

- [MDN — HTTPの概要（日本語）](https://developer.mozilla.org/ja/docs/Web/HTTP/Guides/Overview) — HTTPのリクエスト・レスポンスと通信の基本。
- [Node.js — The Node.js Event Loop](https://nodejs.org/learn/asynchronous-work/event-loop-timers-and-nexttick) — イベントループと非同期処理の基本。
- [Node.js — Don't Block the Event Loop](https://nodejs.org/learn/asynchronous-work/dont-block-the-event-loop) — イベントループをブロックしない設計。
- [NestJS — Custom providers](https://docs.nestjs.com/fundamentals/custom-providers) — 依存性注入（DI）とコンポーネントの責務分離。

### 9.3 DB設計・SQL・内部構造・トランザクション（Step 3〜5）

- [PostgreSQL — Constraints](https://www.postgresql.org/docs/current/ddl-constraints.html) — 主キー・外部キー・一意制約・CHECK制約。
- [PostgreSQL — Using EXPLAIN](https://www.postgresql.org/docs/current/using-explain.html) — SQL実行計画の確認と分析。
- [PostgreSQL — B-Tree Indexes](https://www.postgresql.org/docs/current/btree.html) — B-treeインデックスの仕組み。
- [PostgreSQL — Concurrency Control / MVCC](https://www.postgresql.org/docs/current/mvcc.html) — トランザクションの同時実行制御とMVCC。
- [PostgreSQL — Transaction Isolation](https://www.postgresql.org/docs/current/transaction-iso.html) — 分離レベルと並行トランザクションの挙動。
- [PostgreSQL — Write-Ahead Logging](https://www.postgresql.org/docs/current/wal-intro.html) — WALと障害復旧の基本。
- [PostgreSQL — Routine Vacuuming](https://www.postgresql.org/docs/current/routine-vacuuming.html) — VACUUMの役割と運用。

### 9.4 Redis・キャッシュ（Step 6）

- [Redis — Data types](https://redis.io/docs/latest/develop/data-types/) — Redisで扱えるデータ構造。
- [Redis — Cache-aside](https://redis.io/docs/latest/develop/use-cases/cache-aside/) — DBとキャッシュの連携パターン。

### 9.5 Job・Worker・Queue（Step 7）

- [NestJS — Queues](https://docs.nestjs.com/techniques/queues) — NestJSとBullMQによる非同期処理の実装。
- [NestJS — Background jobs tutorial](https://docs.nestjs.com/tutorials/background-jobs) — バックグラウンドJobの実践例。
- [BullMQ — Jobs](https://docs.bullmq.io/guide/jobs/) — Jobの作成・管理とライフサイクル。
- [BullMQ — Workers](https://docs.bullmq.io/guide/workers/) — Workerの役割と処理方法。
- [BullMQ — Retrying failing jobs](https://docs.bullmq.io/guide/retrying-failing-jobs) — 失敗したJobの再試行。

### 9.6 分散システム・障害対策（Step 8）

- [AWS — トランザクションアウトボックスパターン（日本語）](https://docs.aws.amazon.com/ja_jp/prescriptive-guidance/latest/cloud-design-patterns/transactional-outbox.html) — DB更新とメッセージ発行の二重書き込み問題への対応。
- [BullMQ — Deduplication](https://docs.bullmq.io/guide/jobs/deduplication) — Jobの重複投入を抑制する仕組み。※業務処理全体の冪等性も別途設計する。

### 9.7 インフラ・監視・アーキテクチャ（Step 9〜10）

- [Docker — Compose](https://docs.docker.com/compose/) — 複数コンテナの定義・起動・運用。
- [OpenTelemetry — Observability primer](https://opentelemetry.io/docs/concepts/observability-primer/) — ログ・メトリクス・トレースと可観測性。
- [AWS — Well-Architected Framework](https://docs.aws.amazon.com/wellarchitected/latest/framework/framework.html) — 信頼性・セキュリティ・性能・コストなどの設計観点。

> **参考資料に関する注記**：この10ステップは、上記資料で説明される技術要素をもとに、DBと非同期処理を重点的に学べるよう**独自に整理した学習順序**である。各公式ドキュメントが同じ10ステップを推奨しているわけではない。また、資料にはロードマップの直接の参考にしたものと、各トピックの理解を深めるために追加したものの両方を含む。PostgreSQLの `current` は現在公開されている最新メジャーバージョンの文書を指すため、利用中のバージョンに合わせて確認する。

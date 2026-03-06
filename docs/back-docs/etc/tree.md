[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# プロジェクト構造

```
.
├── @types
│   └── fastify.d.ts
├── LICENSE
├── database
│   └── database.sqlite
├── migrations
│   ├── 001.do.users.sql
│   ├── 001.undo.users.sql
│   ├── ...
├── package-lock.json
├── package.json
├── scripts
│   ├── create-database.ts
│   ├── drop-database.ts
│   ├── migrate.ts
│   └── seed-database.ts
├── src
│   ├── app.ts
│   ├── plugins
│   │   ├── app
│   │   │   ├── auth
│   │   │   ├── users
│   │   │   └── utils
│   │   └── external
│   ├── routes
│   │   └── api
│   │       └── users
│   ├── schemas
│   └── server.ts
├── tsconfig.json
└── uploads
    └── avatar
```

---

## プロジェクトディレクトリ構造の詳細

### 1. `@types`

* **説明:** プロジェクト全体で使う型定義ファイル (.d.ts) をまとめたフォルダ。
* **例:** `fastify.d.ts` — Fastify 関連のカスタム型定義。

---

### 2. `database`

* **説明:** 実際のデータベースファイルを格納するフォルダ。
* **ファイル:** `database.sqlite` — SQLite データベース。

---

### 3. `migrations`

* **説明:** DB スキーマ管理用 SQL スクリプトを格納するフォルダ。
* **目的:** テーブル作成/変更/削除を管理。
* **構成:**

  * `001.do.users.sql`, `001.undo.users.sql` — 最初のマイグレーション/ロールバック
  * `002.do.user_profiles.sql`, `002.undo.user_profiles.sql` — プロフィールテーブル
  * ...
  * 数字は実行順、`.do.` は適用、`.undo.` はロールバック。

---

### 4. `package.json` と `package-lock.json`

* **説明:** 依存関係、スクリプト、メタデータを定義するファイル。

---

### 5. `scripts`

* **説明:** プロジェクト管理スクリプト群。
* **主なファイル:**

  * `create-database.ts` — DB 初期化
  * `drop-database.ts` — DB 削除
  * `migrate.ts` — マイグレーション実行
  * `seed-database.ts` — 初期データ投入

---

### 6. `src`

* **説明:** メインのソースコードフォルダ。
* サブディレクトリ役割:

#### 6-1. `src/app.ts`

* Fastify サーバー初期化と基本設定。

#### 6-2. `src/plugins`

* Fastify プラグインとして整理された機能群。

##### - `app`

* 機能別のコアモジュール。

  * `auth` — 認証関連 (middleware, OAuth, login, 2FA)
  * `users` — ユーザー関連データ処理 (repository など)
  * `utils` — 共通ユーティリティ (エラー処理、ファイル管理、検証など)

##### - `external`

* 外部連携や共通モジュール (env, JWT, Knex, session, QRコードなど)

#### 6-3. `src/routes`

* API ルートモジュールを URL パスごとに整理。
* 例: `/api/users` に関連する認証/ログイン/登録/トークン更新/プロフィール管理。

#### 6-4. `src/schemas`

* JSON Schema / TypeScript インターフェースによるデータ構造定義。
* 認証/ユーザー/登録などのリクエスト・レスポンス検証に使用。

#### 6-5. `src/server.ts`

* Fastify サーバーを実際に起動するエントリーポイント。

---

### 7. `tsconfig.json`

* TypeScript コンパイラ設定。

---

### 8. `uploads`

* ユーザーアップロードファイル格納。
* `avatar` フォルダにプロフィール画像を保存。

---

## Summary

| Directory/File  | Role and Description                     |
| --------------- | ---------------------------------------- |
| `@types`        | Global type declarations repository      |
| `database`      | Location of actual SQLite database file  |
| `migrations`    | SQL scripts for DB schema changes        |
| `scripts`       | Scripts for DB and project management    |
| `src/app.ts`    | Fastify app setup                        |
| `src/plugins`   | Feature plugins code (auth, users, etc.) |
| `src/routes`    | API routing modules                      |
| `src/schemas`   | Data validation schemas                  |
| `src/server.ts` | Server startup entry point               |
| `tsconfig.json` | TypeScript configuration                 |
| `uploads`       | Storage for uploaded files               |

---

## English

# Project Structure

```
.
├── @types
│   └── fastify.d.ts
├── LICENSE
├── database
│   └── database.sqlite
├── migrations
│   ├── 001.do.users.sql
│   ├── 001.undo.users.sql
│   ├── ...
├── package-lock.json
├── package.json
├── scripts
│   ├── create-database.ts
│   ├── drop-database.ts
│   ├── migrate.ts
│   └── seed-database.ts
├── src
│   ├── app.ts
│   ├── plugins
│   │   ├── app
│   │   │   ├── auth
│   │   │   ├── users
│   │   │   └── utils
│   │   └── external
│   ├── routes
│   │   └── api
│   │       └── users
│   ├── schemas
│   └── server.ts
├── tsconfig.json
└── uploads
    └── avatar
```

---

## Detailed Explanation of Project Directory Structure

### 1. `@types`

* **Description:** Folder containing type declaration files (.d.ts) used throughout the project.
* **Example:** `fastify.d.ts` — Custom type declarations related to Fastify.

---

### 2. `database`

* **Description:** Folder where the actual database file is stored.
* **File:** `database.sqlite` — SQLite database file.

---

### 3. `migrations`

* **Description:** Folder containing SQL scripts to manage the database schema.
* **Purpose:** To handle table creation, modification, and deletion.
* **File structure:**

  * `001.do.users.sql`, `001.undo.users.sql` — First migration and rollback scripts
  * `002.do.user_profiles.sql`, `002.undo.user_profiles.sql` — User profile table migration
  * ...
  * The number indicates the execution order; `.do.` scripts apply changes, `.undo.` scripts rollback changes.

---

### 4. `package.json` and `package-lock.json`

* **Description:** Files defining the project dependencies, scripts, and metadata.

---

### 5. `scripts`

* **Description:** Folder containing project management scripts.
* **Key files:**

  * `create-database.ts` — Script to initialize the database
  * `drop-database.ts` — Script to drop/delete the database
  * `migrate.ts` — Script to execute migrations
  * `seed-database.ts` — Script to insert initial seed data

---

### 6. `src`

* **Description:** The main folder containing source code.
* Subdirectory roles:

#### 6-1. `src/app.ts`

* Core app setup and Fastify server instance creation code.

#### 6-2. `src/plugins`

* Collection of features organized as plugins. Structured as Fastify plugins.

##### - `app`

* Core application modules by functionality.

  * `auth` — Authentication related code (middleware, OAuth, login, 2FA, etc.)
  * `users` — User-related data handling (repositories, etc.)
  * `utils` — Common utility functions (error handling, file management, validation, etc.)

##### - `external`

* External integrations or common modules (env variables, JWT, Knex setup, sessions, QR codes, etc.)

#### 6-3. `src/routes`

* Folder containing API route modules, organized by URL path.
* Example: Routes related to `/api/users` like authentication, login, registration, token refresh, profile management, etc.

#### 6-4. `src/schemas`

* JSON Schema or TypeScript interfaces for data structure definitions.
* Used for request/response validation related to authentication, users, registration, etc.

#### 6-5. `src/server.ts`

* The entry point script to actually run the Fastify server.

---

### 7. `tsconfig.json`

* TypeScript compiler configuration file.

---

### 8. `uploads`

* Folder to store user-uploaded files.
* Contains a subfolder `avatar` for profile images.

---

## Summary

| Directory/File  | Role and Description                     |
| --------------- | ---------------------------------------- |
| `@types`        | Global type declarations repository      |
| `database`      | Location of actual SQLite database file  |
| `migrations`    | SQL scripts for DB schema changes        |
| `scripts`       | Scripts for DB and project management    |
| `src/app.ts`    | Fastify app setup                        |
| `src/plugins`   | Feature plugins code (auth, users, etc.) |
| `src/routes`    | API routing modules                      |
| `src/schemas`   | Data validation schemas                  |
| `src/server.ts` | Server startup entry point               |
| `tsconfig.json` | TypeScript configuration                 |
| `uploads`       | Storage for uploaded files               |

---

## 한글

# 프로젝트 구조

```
.
├── @types
│   └── fastify.d.ts
├── LICENSE
├── database
│   └── database.sqlite
├── migrations
│   ├── 001.do.users.sql
│   ├── 001.undo.users.sql
│   ├── ...
├── package-lock.json
├── package.json
├── scripts
│   ├── create-database.ts
│   ├── drop-database.ts
│   ├── migrate.ts
│   └── seed-database.ts
├── src
│   ├── app.ts
│   ├── plugins
│   │   ├── app
│   │   │   ├── auth
│   │   │   ├── users
│   │   │   └── utils
│   │   └── external
│   ├── routes
│   │   └── api
│   │       └── users
│   ├── schemas
│   └── server.ts
├── tsconfig.json
└── uploads
    └── avatar
```

---

## 프로젝트 디렉토리 상세 설명

### 1. `@types`

* **설명:** 프로젝트 전반에서 사용하는 타입 선언 파일(.d.ts) 폴더.
* **예시:** `fastify.d.ts` — Fastify 관련 커스텀 타입 선언.

---

### 2. `database`

* **설명:** 실제 DB 파일이 저장되는 폴더.
* **파일:** `database.sqlite` — SQLite DB 파일.

---

### 3. `migrations`

* **설명:** DB 스키마 관리를 위한 SQL 스크립트 폴더.
* **목적:** 테이블 생성/변경/삭제 관리.
* **구성:**

  * `001.do.users.sql`, `001.undo.users.sql` — 첫 번째 마이그레이션/롤백
  * `002.do.user_profiles.sql`, `002.undo.user_profiles.sql` — 사용자 프로필 테이블
  * ...
  * 숫자는 실행 순서, `.do.` 는 적용, `.undo.` 는 롤백.

---

### 4. `package.json` 및 `package-lock.json`

* **설명:** 의존성, 스크립트, 메타데이터 정의 파일.

---

### 5. `scripts`

* **설명:** 프로젝트 관리 스크립트 폴더.
* **주요 파일:**

  * `create-database.ts` — DB 초기화
  * `drop-database.ts` — DB 삭제
  * `migrate.ts` — 마이그레이션 실행
  * `seed-database.ts` — 초기 데이터 삽입

---

### 6. `src`

* **설명:** 메인 소스 코드 폴더.
* 하위 디렉토리 역할:

#### 6-1. `src/app.ts`

* Fastify 서버 초기화 및 기본 설정.

#### 6-2. `src/plugins`

* Fastify 플러그인 형태로 구성된 기능 모듈.

##### - `app`

* 기능별 코어 모듈.

  * `auth` — 인증 관련 코드 (middleware, OAuth, login, 2FA)
  * `users` — 사용자 데이터 처리 (repository 등)
  * `utils` — 공통 유틸리티 (에러 처리, 파일 관리, 검증 등)

##### - `external`

* 외부 연동 또는 공통 모듈 (env, JWT, Knex, session, QR 코드 등)

#### 6-3. `src/routes`

* URL 경로별 API 라우트 모듈.
* 예: `/api/users` 관련 인증/로그인/등록/토큰 갱신/프로필 관리 등.

#### 6-4. `src/schemas`

* JSON Schema 또는 TypeScript 인터페이스로 데이터 구조 정의.
* 인증, 사용자, 등록 관련 요청/응답 검증에 사용.

#### 6-5. `src/server.ts`

* Fastify 서버를 실행하는 엔트리 포인트.

---

### 7. `tsconfig.json`

* TypeScript 컴파일러 설정 파일.

---

### 8. `uploads`

* 사용자 업로드 파일 저장 폴더.
* `avatar` 폴더에 프로필 이미지 저장.

---

## Summary

| Directory/File  | Role and Description                     |
| --------------- | ---------------------------------------- |
| `@types`        | Global type declarations repository      |
| `database`      | Location of actual SQLite database file  |
| `migrations`    | SQL scripts for DB schema changes        |
| `scripts`       | Scripts for DB and project management    |
| `src/app.ts`    | Fastify app setup                        |
| `src/plugins`   | Feature plugins code (auth, users, etc.) |
| `src/routes`    | API routing modules                      |
| `src/schemas`   | Data validation schemas                  |
| `src/server.ts` | Server startup entry point               |
| `tsconfig.json` | TypeScript configuration                 |
| `uploads`       | Storage for uploaded files               |

---

# ft_transcendence

[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# ft_transcendence

42最終プロジェクトで開発されたリアルタイムPong Webアプリケーションです。  
ターミナルスタイルのUIを中心に、認証、友人管理、リアルタイムゲーム、トーナメント機能を提供します。

## 機能

- リアルタイムPongゲーム (`local_1v1`, `ai_1v1`, `tournament`) 
- ユーザー認証 (ローカルログイン、Google OAuth、JWT/Refresh Token)
- 2FA(OTP)サポート
- 友人管理（追加/削除/閲覧）
- トーナメント作成/進行/閲覧
- WebSocketベースのリアルタイム状態同期
- 多言語対応 (`ko`, `en`, `ja`)
- ターミナルコマンドベースのUX

## テックスタック

- **Frontend**: TypeScript、TailwindCSS、Vanilla JS、i18next
- **Backend**: Node.js、Fastify、TypeScript
- **リアルタイム**: WebSocket
- **データベース**: SQLite + Postgrator migration
- **インフラ**: Docker、Nginx（HTTPSリバースプロキシ）

---

## プロジェクト構造

```text
.
├── backend/          # Fastify API、WebSocket、DB migration/seed
├── frontend/         # Terminal-style SPA
├── data/             # SQLiteデータボリュームマウントパス
├── docs/             # 設計/構造/API関連ドキュメント
├── docker-compose.yml
├── Makefile
└── README.md
```

---

## 前提条件

- Docker / Docker Compose
- Node.js 18+ (ローカル開発時)
- npm

---

## 環境設定

このプロジェクトは以下の環境ファイルが必要です。

- ルート: `.env`
- バックエンド: `backend/.env`
- フロントエンド: `frontend/.env`

`make setup`は上記3つのファイルの存在を検証します。

### `.env.example`ファイルガイド

以下のサンプルファイルをコピーして、実際の環境ファイルを作成してください。

| サンプルファイルパス | 作成対象パス | 説明 |
| --- | --- | --- |
| `./.env.example` | `./.env` | ルートDocker/Make設定(ポート、データパス、プロジェクト名) |
| `./backend/.env.example` | `./backend/.env` | バックエンドサーバー/DB/JWT/OAuth/Rate Limit設定 |
| `./frontend/.env.example` | `./frontend/.env` | フロントエンドAPI/WS URLおよび実行モード設定 |

```bash
cp .env.example .env
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env
```

### 主要な環境変数 (バックエンド基準)

- サーバー: `PORT`、`LOG_LEVEL`
- DB: `SQLITE_DB_PATH`、`CAN_CREATE_DATABASE`、`CAN_DROP_DATABASE`、`CAN_SEED_DATABASE`
- 認証/セキュリティ: `JWT_SECRET`、`COOKIE_SECRET`、`COOKIE_NAME`
- OAuth: `GOOGLE_CLIENT_ID`、`GOOGLE_CLIENT_SECRET`、`GOOGLE_REDIRECT_URI`
- トークン: `ACCESS_TOKEN_EXPIRES_IN`、`REFRESH_TOKEN_EXPIRES_IN`
- 2FA/スケジュール: `TMP_TOKEN_EXPIRES_IN_S`、`CRON_SCHEDULE`
- クライアント: `BASE_URL`

---

## Dockerで実行 (推奨)

```bash
make all
```

### 主要なMakeコマンド

```bash
make setup      # 環境検証 + データディレクトリ作成
make up         # コンテナビルドおよび実行
make down       # コンテナ停止
make clean      # コンテナ/ボリュームクリーンアップ
make fclean     # Dockerリソース全体のクリーンアップ
make status     # 環境/ポート/コンテナ状態表示
make dev-guide  # 開発実行ガイド表示
```

### アクセス先 (Docker)

- Frontend: `http://localhost:8080` → `https://localhost:8443`にリダイレクト
- Backend(API): フロントプロキシ経由 `/api/*`
- API Docs: `https://localhost:8443/api/docs`

---

## ローカル開発モードで実行

2つのターミナルで実行:

```bash
# ターミナル 1
cd backend
npm install
npm run dev
```

```bash
# ターミナル 2
cd frontend
npm install
npm run dev
```

基本開発ポート(コード/ガイド基準):

- Frontend: `http://localhost:5173`
- Backend: `http://localhost:3000`

---

## データベースワークフロー

バックエンドスクリプト:

```bash
cd backend
npm run db:create
npm run db:migrate
npm run db:seed
```

全体リセット:

```bash
npm run db:reset
```

コンテナ実行時にDBファイルが存在しない場合、entrypointでは自動的に`db:reset`を実行します。

---

## API概要

主要なエンドポイントグループ:

- `/api/users/*`
  - ユーザー登録、ログイン(local/google)、ログアウト、トークン更新
  - 自分の情報/プロフィール/アバター/ニックネーム
  - 友人管理
  - 2FA
- `/api/games/*`
  - ゲーム作成/閲覧/キャンセル/状態
- `/api/tournaments/*`
  - トーナメント作成/リスト/詳細/マッチ/履歴

---

## WebSocket

リアルタイムゲーム/トーナメント同期にはWebSocketハンドラーを使用します。  
Nginxは`/ws/*`パスをバックエンドにプロキシします。

---

## ターミナルコマンド (フロントエンド)

代表的なコマンド:

- `help`
- `login`、`register`、`logout`
- `play`
- `friend follow <name>`
- `friend unfollow <name>`
- `friend list`
- `profile [name]`
- `2fa enable|disable|status`
- `set avatar`
- `set name <new_name>`
- `lang ko|en|ja`
- `man controls|rules|ai|tournament|commands`
- `clear`

---

## 協力者

チーム構成、役割分担、貢献ガイドについては、[CONTRIBUTORS.md](CONTRIBUTORS.md)を参照してください。

---

## 注釈

- 初回実行前に`.env.example`ファイルをコピーして各`.env`ファイルを作成してください。
- HTTPSはself-signed証明書を使用しているため、ブラウザー警告が発生する場合があります。

---

## English

# ft_transcendence

A real-time Pong web application developed as a 42 final project.  
It provides authentication, friend management, real-time gaming, and tournament features centered around a terminal-style UI.

## Features

- Real-time Pong game (`local_1v1`, `ai_1v1`, `tournament`) 
- User authentication (local login, Google OAuth, JWT/Refresh Token)
- 2FA (OTP) support
- Friend management (add/remove/view)
- Tournament creation/progress/viewing
- WebSocket-based real-time state synchronization
- Multi-language support (`ko`, `en`, `ja`)
- Terminal command-based UX

## Tech Stack

- **Frontend**: TypeScript, TailwindCSS, Vanilla JS, i18next
- **Backend**: Node.js, Fastify, TypeScript
- **Real-time**: WebSocket
- **Database**: SQLite + Postgrator migration
- **Infrastructure**: Docker, Nginx (HTTPS reverse proxy)

---

## Project Structure

```text
.
├── backend/          # Fastify API, WebSocket, DB migration/seed
├── frontend/         # Terminal-style SPA
├── data/             # SQLite data volume mount path
├── docs/             # Design/structure/API documentation
├── docker-compose.yml
├── Makefile
└── README.md
```

---

## Prerequisites

- Docker / Docker Compose
- Node.js 18+ (for local development)
- npm

---

## Environment Setup

This project requires the following environment files:

- Root: `.env`
- Backend: `backend/.env`
- Frontend: `frontend/.env`

`make setup` validates the existence of these 3 files.

### `.env.example` File Guide

Copy the sample files below to create your actual environment files.

| Sample File Path | Target Path | Description |
| --- | --- | --- |
| `./.env.example` | `./.env` | Root Docker/Make configuration (ports, data path, project name) |
| `./backend/.env.example` | `./backend/.env` | Backend server/DB/JWT/OAuth/Rate Limit configuration |
| `./frontend/.env.example` | `./frontend/.env` | Frontend API/WebSocket URL and execution mode settings |

```bash
cp .env.example .env
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env
```

### Key Environment Variables (Backend reference)

- Server: `PORT`, `LOG_LEVEL`
- Database: `SQLITE_DB_PATH`, `CAN_CREATE_DATABASE`, `CAN_DROP_DATABASE`, `CAN_SEED_DATABASE`
- Auth/Security: `JWT_SECRET`, `COOKIE_SECRET`, `COOKIE_NAME`
- OAuth: `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET`, `GOOGLE_REDIRECT_URI`
- Tokens: `ACCESS_TOKEN_EXPIRES_IN`, `REFRESH_TOKEN_EXPIRES_IN`
- 2FA/Scheduling: `TMP_TOKEN_EXPIRES_IN_S`, `CRON_SCHEDULE`
- Client: `BASE_URL`

---

## Run with Docker (Recommended)

```bash
make all
```

### Main Make Commands

```bash
make setup      # Environment validation + data directory creation
make up         # Build and run containers
make down       # Stop containers
make clean      # Clean up containers/volumes
make fclean     # Clean up all Docker resources
make status     # Display environment/port/container status
make dev-guide  # Display development run guide
```

### Access URLs (Docker)

- Frontend: `http://localhost:8080` → redirects to `https://localhost:8443`
- Backend (API): via frontend proxy `/api/*`
- API Docs: `https://localhost:8443/api/docs`

---

## Run in Local Dev Mode

Run in 2 terminals:

```bash
# terminal 1
cd backend
npm install
npm run dev
```

```bash
# terminal 2
cd frontend
npm install
npm run dev
```

Default development ports (based on code/guides):

- Frontend: `http://localhost:5173`
- Backend: `http://localhost:3000`

---

## Database Workflow

Backend scripts:

```bash
cd backend
npm run db:create
npm run db:migrate
npm run db:seed
```

Full reset:

```bash
npm run db:reset
```

When the container runs, if the DB file doesn't exist, the entrypoint automatically executes `db:reset`.

---

## API Overview

Main endpoint groups:

- `/api/users/*`
  - User registration, login (local/google), logout, token refresh
  - My info/profile/avatar/nickname
  - Friend management
  - 2FA
- `/api/games/*`
  - Game creation/retrieval/cancellation/status
- `/api/tournaments/*`
  - Tournament creation/list/detail/match/history

---

## WebSocket

WebSocket handlers are used for real-time game/tournament synchronization.  
Nginx proxies the `/ws/*` path to the backend.

---

## Terminal Commands (Frontend)

Representative commands:

- `help`
- `login`, `register`, `logout`
- `play`
- `friend follow <name>`
- `friend unfollow <name>`
- `friend list`
- `profile [name]`
- `2fa enable|disable|status`
- `set avatar`
- `set name <new_name>`
- `lang ko|en|ja`
- `man controls|rules|ai|tournament|commands`
- `clear`

---

## Contributors

For team structure, role allocation, and contribution guidelines, see [CONTRIBUTORS.md](CONTRIBUTORS.md).

---

## Notes

- Before first run, copy `.env.example` files to create each `.env` file.
- HTTPS uses a self-signed certificate, so browser warnings may appear.

---

## 한글

# ft_transcendence

42 최종 과제로 제작한 실시간 Pong 웹 애플리케이션입니다.  
터미널 스타일 UI를 중심으로 인증, 친구, 실시간 게임, 토너먼트 기능을 제공합니다.

## Features

- 실시간 Pong 게임 (`local_1v1`, `ai_1v1`, `tournament`) 
- 사용자 인증 (로컬 로그인, Google OAuth, JWT/Refresh Token)
- 2FA(OTP) 지원
- 친구 추가/삭제/조회
- 토너먼트 생성/진행/조회
- WebSocket 기반 실시간 상태 동기화
- 다국어 지원 (`ko`, `en`, `ja`)
- 터미널 커맨드 기반 UX

## Tech Stack

- **Frontend**: TypeScript, TailwindCSS, Vanilla JS, i18next
- **Backend**: Node.js, Fastify, TypeScript
- **Realtime**: WebSocket
- **Database**: SQLite + Postgrator migration
- **Infra**: Docker, Nginx(HTTPS reverse proxy)

---

## Project Structure

```text
.
├── backend/          # Fastify API, WebSocket, DB migration/seed
├── frontend/         # Terminal-style SPA
├── data/             # SQLite 데이터 볼륨 마운트 경로
├── docs/             # 설계/구조/API 관련 문서
├── docker-compose.yml
├── Makefile
└── README.md
```

---

## Prerequisites

- Docker / Docker Compose
- Node.js 18+ (로컬 개발 시)
- npm

---

## Environment Setup

이 프로젝트는 아래 환경 파일을 필요로 합니다.

- 루트: `.env`
- 백엔드: `backend/.env`
- 프론트엔드: `frontend/.env`

`make setup`에서 위 3개 파일 존재 여부를 검증합니다.

### `.env.example` 파일 안내

아래 예시 파일을 복사해 실제 환경 파일을 생성하세요.

| 예시 파일 경로 | 생성 대상 경로 | 설명 |
| --- | --- | --- |
| `./.env.example` | `./.env` | 루트 Docker/Make 설정(포트, 데이터 경로, 프로젝트명) |
| `./backend/.env.example` | `./backend/.env` | 백엔드 서버/DB/JWT/OAuth/Rate Limit 설정 |
| `./frontend/.env.example` | `./frontend/.env` | 프론트 API/WS URL 및 실행 모드 설정 |

```bash
cp .env.example .env
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env
```

### 핵심 환경 변수 (백엔드 기준)

- 서버: `PORT`, `LOG_LEVEL`
- DB: `SQLITE_DB_PATH`, `CAN_CREATE_DATABASE`, `CAN_DROP_DATABASE`, `CAN_SEED_DATABASE`
- 인증/보안: `JWT_SECRET`, `COOKIE_SECRET`, `COOKIE_NAME`
- OAuth: `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET`, `GOOGLE_REDIRECT_URI`
- 토큰: `ACCESS_TOKEN_EXPIRES_IN`, `REFRESH_TOKEN_EXPIRES_IN`
- 2FA/스케줄: `TMP_TOKEN_EXPIRES_IN_S`, `CRON_SCHEDULE`
- 클라이언트: `BASE_URL`

---

## Run with Docker (권장)

```bash
make all
```

### 주요 Make 명령어

```bash
make setup      # 환경 검증 + 데이터 디렉토리 생성
make up         # 컨테이너 빌드 및 실행
make down       # 컨테이너 종료
make clean      # 컨테이너/볼륨 정리
make fclean     # Docker 리소스 전체 정리
make status     # 환경/포트/컨테이너 상태 출력
make dev-guide  # 개발 실행 가이드 출력
```

### 접속 주소 (Docker)

- Frontend: `http://localhost:8080` → `https://localhost:8443`로 리다이렉트
- Backend(API): 프론트 프록시 경유 `/api/*`
- API Docs: `https://localhost:8443/api/docs`

---

## Run in Local Dev Mode

터미널 2개에서 실행:

```bash
# terminal 1
cd backend
npm install
npm run dev
```

```bash
# terminal 2
cd frontend
npm install
npm run dev
```

기본 개발 포트(코드/가이드 기준):

- Frontend: `http://localhost:5173`
- Backend: `http://localhost:3000`

---

## Database Workflow

백엔드 스크립트:

```bash
cd backend
npm run db:create
npm run db:migrate
npm run db:seed
```

전체 초기화:

```bash
npm run db:reset
```

컨테이너 실행 시 DB 파일이 없으면 entrypoint에서 자동으로 `db:reset`을 수행합니다.

---

## API Overview

주요 엔드포인트 그룹:

- `/api/users/*`
  - 회원가입, 로그인(local/google), 로그아웃, 토큰 갱신
  - 내 정보/프로필/아바타/닉네임
  - 친구 관리
  - 2FA
- `/api/games/*`
  - 게임 생성/조회/취소/상태
- `/api/tournaments/*`
  - 토너먼트 생성/목록/상세/매치/히스토리

---

## WebSocket

실시간 게임/토너먼트 동기화를 위해 WebSocket 핸들러를 사용합니다.  
Nginx에서 `/ws/*` 경로를 백엔드로 프록시합니다.

---

## Terminal Commands (Frontend)

대표 커맨드:

- `help`
- `login`, `register`, `logout`
- `play`
- `friend follow <name>`
- `friend unfollow <name>`
- `friend list`
- `profile [name]`
- `2fa enable|disable|status`
- `set avatar`
- `set name <new_name>`
- `lang ko|en|ja`
- `man controls|rules|ai|tournament|commands`
- `clear`

---

## Contributors

팀 구조, 역할 분담, 기여 가이드는 [CONTRIBUTORS.md](CONTRIBUTORS.md)를 참고하세요.

---

## Notes

- 최초 실행 전 `.env.example` 파일을 복사해 각 `.env` 파일을 생성하세요.
- HTTPS는 self-signed 인증서를 사용하므로 브라우저 경고가 발생할 수 있습니다.

## Features

- 실시간 Pong 게임 (`local_1v1`, `ai_1v1`, `tournament`) 
- 사용자 인증 (로컬 로그인, Google OAuth, JWT/Refresh Token)
- 2FA(OTP) 지원
- 친구 추가/삭제/조회
- 토너먼트 생성/진행/조회
- WebSocket 기반 실시간 상태 동기화
- 다국어 지원 (`ko`, `en`, `ja`)
- 터미널 커맨드 기반 UX

## Tech Stack

- **Frontend**: TypeScript, TailwindCSS, Vanilla JS, i18next
- **Backend**: Node.js, Fastify, TypeScript
- **Realtime**: WebSocket
- **Database**: SQLite + Postgrator migration
- **Infra**: Docker, Nginx(HTTPS reverse proxy)

---

## Project Structure

```text
.
├── backend/          # Fastify API, WebSocket, DB migration/seed
├── frontend/         # Terminal-style SPA
├── data/             # SQLite 데이터 볼륨 마운트 경로
├── docs/             # 설계/구조/API 관련 문서
├── docker-compose.yml
├── Makefile
└── README.md
```

---

## Prerequisites

- Docker / Docker Compose
- Node.js 18+ (로컬 개발 시)
- npm

---

## Environment Setup

이 프로젝트는 아래 환경 파일을 필요로 합니다.

- 루트: `.env`
- 백엔드: `backend/.env`
- 프론트엔드: `frontend/.env`

`make setup`에서 위 3개 파일 존재 여부를 검증합니다.

### `.env.example` 파일 안내

아래 예시 파일을 복사해 실제 환경 파일을 생성하세요.

| 예시 파일 경로 | 생성 대상 경로 | 설명 |
| --- | --- | --- |
| `./.env.example` | `./.env` | 루트 Docker/Make 설정(포트, 데이터 경로, 프로젝트명) |
| `./backend/.env.example` | `./backend/.env` | 백엔드 서버/DB/JWT/OAuth/Rate Limit 설정 |
| `./frontend/.env.example` | `./frontend/.env` | 프론트 API/WS URL 및 실행 모드 설정 |

```bash
cp .env.example .env
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env
```

### 핵심 환경 변수 (백엔드 기준)

- 서버: `PORT`, `LOG_LEVEL`
- DB: `SQLITE_DB_PATH`, `CAN_CREATE_DATABASE`, `CAN_DROP_DATABASE`, `CAN_SEED_DATABASE`
- 인증/보안: `JWT_SECRET`, `COOKIE_SECRET`, `COOKIE_NAME`
- OAuth: `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET`, `GOOGLE_REDIRECT_URI`
- 토큰: `ACCESS_TOKEN_EXPIRES_IN`, `REFRESH_TOKEN_EXPIRES_IN`
- 2FA/스케줄: `TMP_TOKEN_EXPIRES_IN_S`, `CRON_SCHEDULE`
- 클라이언트: `BASE_URL`

---

## Run with Docker (권장)

```bash
make all
```

### 주요 Make 명령어

```bash
make setup      # 환경 검증 + 데이터 디렉토리 생성
make up         # 컨테이너 빌드 및 실행
make down       # 컨테이너 종료
make clean      # 컨테이너/볼륨 정리
make fclean     # Docker 리소스 전체 정리
make status     # 환경/포트/컨테이너 상태 출력
make dev-guide  # 개발 실행 가이드 출력
```

### 접속 주소 (Docker)

- Frontend: `http://localhost:8080` → `https://localhost:8443`로 리다이렉트
- Backend(API): 프론트 프록시 경유 `/api/*`
- API Docs: `https://localhost:8443/api/docs`

---

## Run in Local Dev Mode

터미널 2개에서 실행:

```bash
# terminal 1
cd backend
npm install
npm run dev
```

```bash
# terminal 2
cd frontend
npm install
npm run dev
```

기본 개발 포트(코드/가이드 기준):

- Frontend: `http://localhost:5173`
- Backend: `http://localhost:3000`

---

## Database Workflow

백엔드 스크립트:

```bash
cd backend
npm run db:create
npm run db:migrate
npm run db:seed
```

전체 초기화:

```bash
npm run db:reset
```

컨테이너 실행 시 DB 파일이 없으면 entrypoint에서 자동으로 `db:reset`을 수행합니다.

---

## API Overview

주요 엔드포인트 그룹:

- `/api/users/*`
  - 회원가입, 로그인(local/google), 로그아웃, 토큰 갱신
  - 내 정보/프로필/아바타/닉네임
  - 친구 관리
  - 2FA
- `/api/games/*`
  - 게임 생성/조회/취소/상태
- `/api/tournaments/*`
  - 토너먼트 생성/목록/상세/매치/히스토리

---

## WebSocket

실시간 게임/토너먼트 동기화를 위해 WebSocket 핸들러를 사용합니다.  
Nginx에서 `/ws/*` 경로를 백엔드로 프록시합니다.

---

## Terminal Commands (Frontend)

대표 커맨드:

- `help`
- `login`, `register`, `logout`
- `play`
- `friend follow <name>`
- `friend unfollow <name>`
- `friend list`
- `profile [name]`
- `2fa enable|disable|status`
- `set avatar`
- `set name <new_name>`
- `lang ko|en|ja`
- `man controls|rules|ai|tournament|commands`
- `clear`

---

## Contributors

팀 구조, 역할 분담, 기여 가이드는 [CONTRIBUTORS.md](CONTRIBUTORS.md)를 참고하세요.

---

## Notes

- 최초 실행 전 `.env.example` 파일을 복사해 각 `.env` 파일을 생성하세요.
- HTTPS는 self-signed 인증서를 사용하므로 브라우저 경고가 발생할 수 있습니다.

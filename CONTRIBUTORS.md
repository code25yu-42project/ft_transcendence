# Contributors

[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# 貢献者

## チーム構成

### 🤝 全体協業 (Team-wide)

- データベーススキーマの設計
- APIおよびWebSocket通信プロトコルの議論と合意
- 統合テストおよびコードレビュー
- デプロイメントおよびインフラストラクチャ管理（Docker、Nginx、docker-compose）

---

## 担当役割

### 🔧 バックエンドエンジニア (Me)

**認証とセキュリティ**
- ユーザー認証システムの設計と実装（サインアップ、ローカルログイン、Google OAuth）
- JWTおよびRefresh Tokenベースのセッション管理
- 2段階認証（OTP）機能の導入
- Cookieおよびセッション管理

**ユーザー機能**
- 友人管理機能の開発（追加、削除、表示）
- ユーザープロフィールおよびゲーム履歴管理バックエンドの構築
- ユーザーアバター/ニックネーム管理

**API開発**
- `/api/users/*` - 認証、ログイン、プロフィール、友人管理
- API設計仕様書の作成

**デプロイメント＆インフラ**
- DockerおよびDocker-compose環境の構築
- SQLiteデータベースマイグレーションおよびシーディング

**計画参加**
- サービスおよびデザインコンセプト

---

### 🎨 フロントエンドエンジニア (A, B)

- フロントエンド全体のUI/UX実装（ターミナルスタイルインターフェース）
- ユーザーゲーム結果ダッシュボードのフロントエンド実装
- 多言語（i18n）対応（`ko`、`en`、`ja`）
- Dockerおよびnginx環境設定
- モーダル/コマンドハンドラの開発

---

### 🎮 ゲームエンジニア (A, B)

**ゲーム実装**
- リアルタイムPongゲームロジックの実装（クライアント＆サーバー）
- AIプレイヤーアルゴリズムの開発（`easy`、`medium`、`hard`難易度）
- ゲーム状態管理およびスコア計算

**リアルタイム通信**
- WebSocketベースのリアルタイムゲーム状態同期
- ゲームメッセージプロトコルの設計と実装

**トーナメント**
- トーナメントゲームロジックの実装（クライアント＆サーバー）
- 対戦表生成およびラウンド管理
- トーナメント状態の追跡

---

## テックスタック

| レイヤー | 技術 |
| --- | --- |
| **Frontend** | TypeScript、TailwindCSS、Vanilla JS、i18next |
| **Backend** | Node.js、Fastify、TypeScript |
| **Realtime** | WebSocket |
| **Database** | SQLite + Postgrator migration |
| **Infra** | Docker、Nginx、docker-compose |

---

## 開発環境

- **パッケージマネージャー**: npm
- **バージョン管理**: Git
- **テスト**: CLIインターフェスを通じた手動テスト
- **API ドキュメント**: Swagger/OpenAPI（Fastify Swagger）

---

## 貢献ガイド

各機能開発時：
1. 担当エンジニアを確認した後に作業
2. コードレビュー後にマージ
3. 統合テスト実行
4. デプロイ前の検証

---

**プロジェクト期間**: 2025.06-2025.07

---

## English

# Contributors

## Team Structure

### 🤝 Team-wide Collaboration

- Database schema design
- API and WebSocket communication protocol discussion and agreement
- Integrated testing and code review
- Deployment and infrastructure management (Docker, Nginx, docker-compose)

---

## Role Assignments

### 🔧 Backend Engineer (Me)

**Authentication & Security**
- Design and implementation of user authentication system (signup, local login, Google OAuth)
- JWT and Refresh Token-based session management
- Two-factor authentication (OTP) feature implementation
- Cookie and session management

**User Features**
- Friend management feature development (add, remove, view)
- User profile and game history management backend construction
- User avatar/nickname management

**API Development**
- `/api/users/*` - authentication, login, profile, friend management
- API design specification writing

**Deployment & Infrastructure**
- Docker and docker-compose environment setup
- SQLite database migration and seeding

**Planning Participation**
- Service and design concept

---

### 🎨 Frontend Engineers (A, B)

- Complete frontend UI/UX implementation (terminal-style interface)
- User game result dashboard frontend implementation
- Multi-language (i18n) support (`ko`, `en`, `ja`)
- Docker and nginx environment configuration
- Modal/command handler development

---

### 🎮 Game Engineers (A, B)

**Game Implementation**
- Real-time Pong game logic implementation (client & server)
- AI player algorithm development (`easy`, `medium`, `hard` difficulty levels)
- Game state management and score calculation

**Real-time Communication**
- WebSocket-based real-time game state synchronization
- Game message protocol design and implementation

**Tournament**
- Tournament game logic implementation (client & server)
- Match bracket generation and round management
- Tournament state tracking

---

## Tech Stack

| Layer | Technology |
| --- | --- |
| **Frontend** | TypeScript, TailwindCSS, Vanilla JS, i18next |
| **Backend** | Node.js, Fastify, TypeScript |
| **Realtime** | WebSocket |
| **Database** | SQLite + Postgrator migration |
| **Infra** | Docker, Nginx, docker-compose |

---

## Development Environment

- **Package Manager**: npm
- **Version Control**: Git
- **Testing**: Manual testing through CLI interface
- **API Documentation**: Swagger/OpenAPI (Fastify Swagger)

---

## Contribution Guide

When developing each feature:
1. Confirm the responsible engineer before working
2. Merge after code review
3. Conduct integrated testing
4. Validate before deployment

---

**Project Period**: 2025.06-2025.07

---

## 한글

# Contributors

## Team Structure

### 🤝 공동 작업 (Team-wide)

- 데이터베이스 스키마 설계
- API 및 WebSocket 통신 규약 논의 및 합의
- 통합 테스트 및 코드 리뷰
- 배포 및 인프라 관리 (Docker, Nginx, docker-compose)

---

## 담당 역할

### 🔧 Backend Engineer (Me)

**인증 & 보안**
- 사용자 인증 시스템 설계 및 구현 (회원가입, 로컬 로그인, Google OAuth)
- JWT 및 Refresh Token 기반 세션 관리
- 2단계 인증(OTP) 기능 도입
- 쿠키 및 세션 관리

**사용자 기능**
- 친구 관리 기능 개발 (추가, 삭제, 조회)
- 유저 프로필 및 게임 히스토리 관리 백엔드 구축
- 사용자 아바타/닉네임 관리

**API 개발**
- `/api/users/*` - 인증, 로그인, 프로필, 친구 관리
- API 설계 명세 작성

**배포 & 인프라**
- Docker 및 docker-compose 환경 구축
- SQLite 데이터베이스 마이그레이션 및 시딩

**기획 참여**
- 서비스 및 디자인 컨셉

---

### 🎨 Frontend Engineers (A, B)

- 전체 프론트엔드 UI/UX 구현 (터미널 스타일 인터페이스)
- 유저 게임 결과 대시보드 프론트엔드 구현
- 다국어(i18n) 지원 (`ko`, `en`, `ja`)
- Docker 및 nginx 환경 구성
- 모달/커맨드 핸들러 개발

---

### 🎮 Game Engineers (A, B)

**게임 구현**
- 실시간 Pong 게임 로직 구현 (클라이언트 & 서버)
- AI 플레이어 알고리즘 개발 (`easy`, `medium`, `hard` 난이도)
- 게임 상태 관리 및 스코어 계산

**실시간 통신**
- WebSocket 기반 실시간 게임 상태 동기화
- 게임 메시지 프로토콜 설계 및 구현

**토너먼트**
- 토너먼트 게임 로직 구현 (클라이언트 & 서버)
- 대진표 생성 및 라운드 관리
- 토너먼트 상태 추적

---

## 기술 스택

| 계층 | 기술 |
| --- | --- |
| **Frontend** | TypeScript, TailwindCSS, Vanilla JS, i18next |
| **Backend** | Node.js, Fastify, TypeScript |
| **Realtime** | WebSocket |
| **Database** | SQLite + Postgrator migration |
| **Infra** | Docker, Nginx, docker-compose |

---

## 개발 환경

- **Package Manager**: npm
- **Version Control**: Git
- **Testing**: Manual testing through CLI interface
- **API Documentation**: Swagger/OpenAPI (Fastify Swagger)

---

## 기여 가이드

각 기능 개발 시:
1. 담당 엔지니어 확인 후 작업
2. 코드 리뷰 후 병합
3. 통합 테스트 진행
4. 배포 전 검증

---

**프로젝트 기간**: 2025.06-2025.07

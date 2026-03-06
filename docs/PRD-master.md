# PRD-master

[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# PRD 要件マスター

| Requirement ID | Dependencies | 説明 | ユーザーストーリー | 予想される行動/結果 |
| --- | --- | --- | --- | --- |
| WEB-FASTIFY | None | バックエンドフレームワーク選定 | 開発者として、バックエンドがNode.jsのFastifyを使うことで高いパフォーマンスになることを望みます。 | バックエンドはNode.js上のFastifyで実装され、パフォーマンス問題なく必要なエンドポイントを公開します。 |
| WEB-TYPESCRIPT | None | フロントエンド技術 | 開発者として、TypeScriptとTailwind CSSでUIを構築し、保守しやすいことを望みます。 | フロントエンドはTypeScriptとTailwind CSSのみで構築されたSPAで、他のフレームワークやツールキットは使いません。 |
| WEB-SQLITE | WEB-FASTIFY | データベース選定 | 開発者として、SQLiteを使用して軽量なファイルベースDBに保存したい。 | すべてのアプリデータはSQLiteに保存され、バックエンドで初期化・アクセスされます。 |
| WEB-SPA-NAV | WEB-TYPESCRIPT | SPAナビゲーション | ユーザーとして、ブラウザーの戻る/進むを自然に使えるSPAナビゲーションを望みます。 | ページ全体の再読み込みなしに遷移し、ブラウザー履歴を尊重します。 |
| WEB-ERROR-FREE | WEB-TYPESCRIPT | エラーのない閲覧体験 | ユーザーとして、未処理のエラーや警告が出ず堅牢に感じたい。 | ユーザー操作中にコンソールエラー/警告が出ません。 |
| WEB-BROWSER-COMPAT | WEB-TYPESCRIPT | 追加ブラウザー対応 | ユーザーとして、別のブラウザーでも使えるようにしたい。 | 少なくとも1つ以上の追加ブラウザーで正しく動作・表示されます。 |
| WEB-MULTI-LANG | WEB-TYPESCRIPT | 多言語対応 | ユーザーとして、好みの言語で利用できるようにしたい。 | 最低3言語をサポートし、言語切替と主要コンテンツの翻訳が提供されます。 |
| WEB-DOCKER | WEB-FASTIFY | コンテナ化デプロイ | 運用者として、1コマンドで起動できるDocker化を望みます。 | 単一コマンドでDockerコンテナがビルド/起動され、全サービスが自動起動します。 |
| SECURITY-PASSWORD-HASH | WEB-FASTIFY, WEB-SQLITE | 安全なパスワード保存 | ユーザーとして、パスワードがハッシュ化され安全であってほしい。 | すべてのパスワードは強力なアルゴリズムでハッシュ化して保存されます。 |
| SECURITY-INJECTION-XSS | WEB-FASTIFY | インジェクション/XSS対策 | ユーザーとして、攻撃から保護されデータが安全であってほしい。 | 入力はサーバー側で検証/サニタイズされ、SQLインジェクションとXSSを防ぎます。 |
| SECURITY-HTTPS-WSS | WEB-FASTIFY | 暗号化通信 | ユーザーとして、HTTPS/WSSで安全に通信したい。 | すべてのHTTPはTLSで提供され、WebSocketはwssを使用します。 |
| SECURITY-VALIDATION | WEB-FASTIFY, SECURITY-INJECTION-XSS | サーバー側バリデーション | ユーザーとして、無効な入力が拒否されることを望みます。 | バックエンドは処理/保存前にすべての入力を検証します。 |
| SECURITY-AUTH-ROUTES | WEB-FASTIFY, SECURITY-PASSWORD-HASH | 保護されたAPIルート | 認証ユーザーとして、未認可アクセスがブロックされることを望みます。 | ルートは必要に応じて認証/認可チェックを行います。 |
| SECURITY-STRONG-HASH | SECURITY-PASSWORD-HASH | 強力なハッシュアルゴリズム | セキュリティ担当として、将来も安全なハッシュ基準を望みます。 | パスワードはbcrypt/Argon2など強力なアルゴリズムを適切なコストで使用します。 |
| SECURITY-ENV-VARS | WEB-FASTIFY | 環境変数管理 | 開発者として、資格情報を.envに置き漏洩を防ぎたい。 | すべての機密キー/資格情報はgitで無視される.envから読み込みます。 |
| USER-MGMT-GOOGLE-AUTH | WEB-FASTIFY, SECURITY-HTTPS-WSS, SECURITY-AUTH-ROUTES, SECURITY-ENV-VARS | Google サインイン認証 | ユーザーとして、Googleで素早くログインしたい。 | Google OAuthが統合され、安全な認証フローが利用できます。 |
| USER-MGMT-REGISTRATION | WEB-FASTIFY, WEB-SQLITE, SECURITY-PASSWORD-HASH | ユーザー登録 | ユーザーとして、安全に登録してアカウントを作成したい。 | 安全な検証で一意の資格情報を持つアカウントを作成し、DBに保存します。 |
| USER-MGMT-LOGIN | SECURITY-PASSWORD-HASH, USER-MGMT-REGISTRATION | 標準ログイン | 登録ユーザーとして、安全にログインしてアカウントにアクセスしたい。 | 適切なセッション管理のもとで認証できます。 |
| USER-MGMT-2FA-JWT | SECURITY-PASSWORD-HASH, USER-MGMT-REGISTRATION, USER-MGMT-LOGIN | 2FA と JWT | ユーザーとして、2FAと安全なトークンで安全性を高めたい。 | 2FAはSMS/アプリ/メールで提供され、セッションはJWTで認証/認可されます。 |
| USER-MGMT-DISPLAY-NAME | USER-MGMT-LOGIN | 表示名設定 | ユーザーとして、トーナメントに参加するため一意の表示名を設定したい。 | 表示名は一意性を検証して設定/更新できます。 |
| USER-MGMT-PROFILE-UPDATE | USER-MGMT-LOGIN | プロフィール更新 | ユーザーとして、プロフィール情報を更新して最新に保ちたい。 | セキュアなUIからプロフィール情報を変更できます。 |
| USER-MGMT-AVATAR | WEB-SQLITE, SECURITY-VALIDATION, USER-MGMT-LOGIN | アバターアップロード | ユーザーとして、アバターをアップロードしてプロフィールを個人化したい。 | ファイル検証付きでアバターをアップロードでき、未設定ならデフォルトが提供されます。 |
| USER-MGMT-FRIENDS | WEB-SQLITE, USER-MGMT-LOGIN, USER-MGMT-DISPLAY-NAME | 友達システム | ユーザーとして、友達を追加しステータスを見て交流したい。 | 友達の追加とオンライン/オフライン状態のリアルタイム表示が可能です。 |
| USER-MGMT-MATCH-HISTORY | USER-MGMT-LOGIN, GAME-LOCAL-MP | 対戦履歴 | ユーザーとして、過去の試合を確認したい。 | 1v1の対戦履歴、日付、対戦相手、結果を確認できます。 |
| USER-MGMT-PROFILE-STATS | USER-MGMT-LOGIN, USER-MGMT-MATCH-HISTORY | プロフィール統計 | ユーザーとして、勝敗などの統計をプロフィールで確認したい。 | 勝利数、敗北数、勝率などの統計が表示されます。 |
| USER-MGMT-DUPLICATE-HANDLING | USER-MGMT-REGISTRATION | 重複処理 | ユーザーとして、重複時に分かりやすいフィードバックがほしい。 | 重複ユーザー名/メールは適切に処理され明確なエラーと提案が表示されます。 |
| GAME-LOCAL-MP | WEB-FASTIFY, WEB-TYPESCRIPT | ローカルマルチプレイ | プレイヤーとして、同じキーボードで友人とPongを遊びたい。 | 2人が同じキーボードでパドルを操作しブラウザー内でリアルタイム対戦できます。 |
| GAME-PLAYER-REG | WEB-FASTIFY, WEB-TYPESCRIPT | プレイヤー登録 | 参加者として、トーナメント開始時にエイリアスを入力したい。 | トーナメント開始時に各プレイヤーが一意のエイリアスを入力し、新規トーナメントでリセットされます。 |
| GAME-TOURNAMENT | GAME-LOCAL-MP, GAME-PLAYER-REG | トーナメント | 競技者として、複数プレイヤーで連続試合するトーナメントが欲しい。 | ブラケットやキューで試合順が表示され、順番に対戦し次の試合も分かります。 |
| GAME-MATCHMAKING | GAME-TOURNAMENT | マッチメイキング告知 | 観戦者として、次の対戦者を知りたい。 | システムが自動的に試合をスケジュールし、現在と次のプレイヤーを表示します。 |
| GAME-PADDLE-SPEED | GAME-LOCAL-MP | パドル速度の統一 | プレイヤーとして、AIを含むパドル速度が同じで公平であってほしい。 | すべての条件で人間/AIのパドル速度が統一されます。 |
| GAME-PONG-MECHANICS | GAME-LOCAL-MP | Pongメカニクス | プレイヤーとして、1972年のPong体験を再現してほしい。 | ボール移動、得点、操作はオリジナルPongを再現します。 |
| GAME-SERVER-LOGIC | WEB-FASTIFY, WEB-SQLITE, GAME-PONG-MECHANICS | サーバー側ゲームロジック | 開発者として、ゲームロジックがサーバー側にあり一貫性があることを望みます。 | サーバーは衝突検出、得点、操作などをリアルタイム更新で処理します。 |
| GAME-API-ENDPOINTS | GAME-SERVER-LOGIC, SECURITY-AUTH-ROUTES | ゲームAPI実装 | 開発者として、外部クライアントがPongと連携できるAPIが欲しい。 | RESTful APIがゲーム初期化、操作、状態取得、マッチ管理を認証付きで提供します。 |
| GAME-CLI-SUPPORT | GAME-API-ENDPOINTS, GAME-SERVER-LOGIC | CLIサポート | 開発者として、WebなしでテストできるCLIアクセスが欲しい。 | CLIでAPIを呼び出し、テスト/運用目的の部分的な操作が可能です。 |
| GAME-STATE-MANAGEMENT | GAME-SERVER-LOGIC, WEB-SQLITE | リアルタイム状態管理 | プレイヤーとして、低遅延で滑らかなゲームを望みます。 | サーバーはゲーム状態をリアルタイム同期し、遅延を最小化しDBに保存します。 |
| GAME-WEB-INTEGRATION | GAME-API-ENDPOINTS, WEB-TYPESCRIPT, GAME-STATE-MANAGEMENT | Web統合 | ユーザーとして、Webサイトでサーバー側Pongをシームレスに遊びたい。 | Web UIがサーバー側APIと統合され、クライアント並みの操作感を提供します。 |
| AI-OPPONENT | GAME-LOCAL-MP, GAME-PADDLE-SPEED | 予測動作を持つAI対戦相手 | ソロプレイヤーとして、練習用に挑戦的なAIが欲しい。 | AIは1Hzでキーボード入力をシミュレートし、A*を除くアルゴリズムで適応的かつ戦略的に勝利を目指します。 |
| POLICY-LIBRARY-CONSTRAINTS | None | ライブラリ使用制約 | 開発者として、要件に沿ったライブラリ利用方針が欲しい。 | 完全な機能実装ライブラリは禁止。単純な小タスク用の小規模ライブラリのみ許可。 |
| POLICY-MODULE-GUIDELINES | POLICY-LIBRARY-CONSTRAINTS | モジュール実装基準 | 開発者として、モジュール実装が要件と整合していることを望みます。 | すべてのモジュールは指定制約に従い、セキュリティ/技術要件と整合します。 |

---

## English

| Requirement ID | Dependencies | Description | User Story | Expected Behavior/Outcome |
| --- | --- | --- | --- | --- |
| WEB-FASTIFY | None | Backend framework selection | As a developer, I want the backend to use Fastify with Node.js so that the server is performant. | The backend is implemented with Fastify on Node.js, exposing required endpoints without performance issues. |
| WEB-TYPESCRIPT | None | Frontend technology | As a developer, I want to build the UI with TypeScript and Tailwind CSS so it is maintainable. | The frontend is a single-page application built only with TypeScript and Tailwind CSS, no other frameworks or toolkits. |
| WEB-SQLITE | WEB-FASTIFY | Database choice | As a developer, I want to use SQLite so that data is stored in a lightweight, file-based database. | All application data is persisted in a SQLite database instance, initialized and accessed by the backend. |
| WEB-SPA-NAV | WEB-TYPESCRIPT | Single-page application behavior | As a user, I want SPA navigation so I can use the browser's back/forward buttons naturally. | Navigation works without full page reloads and respects browser history controls. |
| WEB-ERROR-FREE | WEB-TYPESCRIPT | Error-free browsing | As a user, I want no unhandled errors or warnings so the site feels robust. | No console errors or warnings appear during user interaction. |
| WEB-BROWSER-COMPAT | WEB-TYPESCRIPT | Extend web application compatibility to an additional browser. | As a user, I want to use the application in different browsers so I have more choices. | The web application functions correctly and displays correctly in at least one additional web browser. |
| WEB-MULTI-LANG | WEB-TYPESCRIPT | Implement support for multiple languages. | As a user, I want to use the website in my preferred language so it's more accessible. | The website supports a minimum of three languages with a language switcher and translated essential content. |
| WEB-DOCKER | WEB-FASTIFY | Containerized deployment | As an operator, I want a Dockerized setup so I can launch the app with one command. | A Docker container is built and run with a single command, starting all services automatically. |
| SECURITY-PASSWORD-HASH | WEB-FASTIFY, WEB-SQLITE | Secure password storage | As a user, I want my password hashed so my account is protected. | All passwords are hashed with a strong algorithm before being stored in the database. |
| SECURITY-INJECTION-XSS | WEB-FASTIFY | Injection and XSS protection | As a user, I want safeguards against attacks so my data is safe. | Input is validated and sanitized on server-side to prevent SQL injection and XSS. |
| SECURITY-HTTPS-WSS | WEB-FASTIFY | Encrypted transport | As a user, I want HTTPS/WSS so my communication is secure. | All HTTP traffic is served over TLS and WebSocket connections use wss protocol. |
| SECURITY-VALIDATION | WEB-FASTIFY, SECURITY-INJECTION-XSS | Server-side validation | As a user, I want form inputs validated so invalid data is rejected. | The backend validates all user input before processing or persisting. |
| SECURITY-AUTH-ROUTES | WEB-FASTIFY, SECURITY-PASSWORD-HASH | Protected API routes | As an authenticated user, I want secure endpoints so unauthorized access is blocked. | Routes enforce authentication and authorization checks where applicable. |
| SECURITY-STRONG-HASH | SECURITY-PASSWORD-HASH | Strong hashing algorithm | As a security officer, I want modern hashing standards so passwords remain safe over time. | Passwords use a strong hashing algorithm (e.g., bcrypt, Argon2) with appropriate cost parameters. |
| SECURITY-ENV-VARS | WEB-FASTIFY | Environment variable management | As a developer, I want credentials in .env so secrets are not exposed. | All sensitive keys and credentials are loaded from a .env file ignored by git. |
| USER-MGMT-GOOGLE-AUTH | WEB-FASTIFY, SECURITY-HTTPS-WSS, SECURITY-AUTH-ROUTES, SECURITY-ENV-VARS | Google Sign-in authentication | As a user, I want to sign in with Google so I can log in quickly. | Google OAuth is integrated, allowing secure remote authentication flows. |
| USER-MGMT-REGISTRATION | WEB-FASTIFY, WEB-SQLITE, SECURITY-PASSWORD-HASH | User subscription and registration | As a user, I want to securely subscribe to the website so I can create an account. | Users can register with secure validation, creating accounts with unique credentials stored safely in the database. |
| USER-MGMT-LOGIN | SECURITY-PASSWORD-HASH, USER-MGMT-REGISTRATION | Standard user authentication | As a registered user, I want to securely log in so I can access my account. | Registered users can authenticate securely using their credentials with proper session management. |
| USER-MGMT-2FA-JWT | SECURITY-PASSWORD-HASH, USER-MGMT-REGISTRATION, USER-MGMT-LOGIN | Two-Factor Authentication and JWT | As a user, I want 2FA and secure tokens so my account security is enhanced. | 2FA is implemented via SMS/app/email with user-friendly setup process and sessions use JWT for secure authentication and authorization. |
| USER-MGMT-DISPLAY-NAME | USER-MGMT-LOGIN | Display name selection | As a user, I want to select a unique display name so I can participate in tournaments. | Users can choose and update unique display names for tournament participation with validation for uniqueness. |
| USER-MGMT-PROFILE-UPDATE | USER-MGMT-LOGIN | User information updates | As a user, I want to update my profile information so I can keep my account current. | Users can modify their profile details including personal information and preferences through a secure interface. |
| USER-MGMT-AVATAR | WEB-SQLITE, SECURITY-VALIDATION, USER-MGMT-LOGIN | Avatar upload functionality | As a user, I want to upload an avatar so I can personalize my profile. | Users can upload custom avatars with appropriate file validation, and a default avatar is provided if none is uploaded. |
| USER-MGMT-FRIENDS | WEB-SQLITE, USER-MGMT-LOGIN, USER-MGMT-DISPLAY-NAME | Friends system | As a user, I want to add friends and see their status so I can connect with other players. | Users can add others as friends and view their online/offline status in real-time. |
| USER-MGMT-MATCH-HISTORY | USER-MGMT-LOGIN, GAME-LOCAL-MP | Match history tracking | As a user, I want to view my match history so I can review past games. | Each user has detailed match history including 1v1 games, dates, opponents, and results accessible to logged-in users. |
| USER-MGMT-PROFILE-STATS | USER-MGMT-LOGIN, USER-MGMT-MATCH-HISTORY | User profile stats display | As a user, I want to see my game statistics on my profile so I can track my performance. | User profiles display aggregated stats such as wins, losses, win/loss ratio, and other relevant performance metrics derived from match history. |
| USER-MGMT-DUPLICATE-HANDLING | USER-MGMT-REGISTRATION | Duplicate username/email handling | As a user, I want clear feedback on username conflicts so I can choose an available identity. | System provides logical handling of duplicate usernames/emails with clear error messages and suggestions. |
| GAME-LOCAL-MP | WEB-FASTIFY, WEB-TYPESCRIPT | Local multiplayer gameplay | As a player, I want to play Pong with a friend on the same keyboard so I can enjoy local matches. | Two players can control paddles on one keyboard and play Pong in real time within the browser. |
| GAME-PLAYER-REG | WEB-FASTIFY, WEB-TYPESCRIPT | Player registration | As a participant, I want to enter an alias at tournament start so I have an identity. | On tournament start, each player inputs a unique alias, which resets for new tournaments. |
| GAME-TOURNAMENT | GAME-LOCAL-MP, GAME-PLAYER-REG | Tournament system | As a competitor, I want a tournament mode so I can play sequential matches with multiple players. | A bracket or queue displays match order and participants, allowing players to play turns and see upcoming matches. |
| GAME-MATCHMAKING | GAME-TOURNAMENT | Matchmaking announcements | As a spectator, I want to see who plays next so I can follow the tournament flow. | The system automatically schedules matches and displays the current and next players. |
| GAME-PADDLE-SPEED | GAME-LOCAL-MP | Consistent paddle speed | As a player, I want all paddles (including AI) to move at the same speed so it's fair. | Paddle speed is uniform across human and AI players under all conditions. |
| GAME-PONG-MECHANICS | GAME-LOCAL-MP | Authentic Pong gameplay | As a player, I want the game to capture classic Pong mechanics so it feels nostalgic. | Ball movement, scoring, and controls emulate the original 1972 Pong experience. |
| GAME-SERVER-LOGIC | WEB-FASTIFY, WEB-SQLITE, GAME-PONG-MECHANICS | Server-side game logic | As a developer, I want game logic on the server so gameplay is authoritative and consistent. | Server handles all game mechanics including ball movement, collision detection, scoring, and player interactions with real-time updates. |
| GAME-API-ENDPOINTS | GAME-SERVER-LOGIC, SECURITY-AUTH-ROUTES | Game API implementation | As a developer, I want a game API so external clients can interact with Pong games. | RESTful API endpoints support game initialization, player controls, game state queries, and match management with proper authentication. |
| GAME-CLI-SUPPORT | GAME-API-ENDPOINTS, GAME-SERVER-LOGIC | Command-line interface support | As a developer, I want CLI access to games so I can test and interact without the web interface. | Command-line interface allows partial game interaction through API calls for testing and administrative purposes. |
| GAME-STATE-MANAGEMENT | GAME-SERVER-LOGIC, WEB-SQLITE | Real-time game state management | As a player, I want responsive gameplay so the game feels smooth and immediate. | Server maintains and synchronizes game state in real-time with minimal latency, persisting match data to database. |
| GAME-WEB-INTEGRATION | GAME-API-ENDPOINTS, WEB-TYPESCRIPT, GAME-STATE-MANAGEMENT | Web application integration | As a user, I want to play server-side Pong through the website so I have a seamless experience. | Web interface integrates with server-side game API providing real-time gameplay with the same responsive feel as client-side games. |
| AI-OPPONENT | GAME-LOCAL-MP, GAME-PADDLE-SPEED | AI opponent with predictive behavior | As a solo player, I want a challenging AI so I can practice when alone. | An AI agent plays by simulating keyboard input at 1Hz, using alternative algorithms (excluding A*) with adaptive and strategic decision-making capable of winning. |
| POLICY-LIBRARY-CONSTRAINTS | None | Library usage constraints | As a developer, I want clear guidelines on library usage so the implementation follows requirements. | Complete solutions for entire features are prohibited; only small libraries for simple, unique subtasks are allowed. |
| POLICY-MODULE-GUIDELINES | POLICY-LIBRARY-CONSTRAINTS |  | As a developer, I want implementation standards so modules align with project requirements. | All module implementations must follow the specified constraints and align with overarching security and technical requirements. |

---

## 한글

# PRD 요구사항 마스터

| Requirement ID | Dependencies | 설명 | 사용자 스토리 | 기대 결과 |
| --- | --- | --- | --- | --- |
| WEB-FASTIFY | None | 백엔드 프레임워크 선택 | 개발자로서, Node.js의 Fastify를 사용해 성능이 좋은 서버를 원합니다. | 백엔드는 Fastify로 구현되며, 성능 문제 없이 필요한 엔드포인트를 제공합니다. |
| WEB-TYPESCRIPT | None | 프론트엔드 기술 | 개발자로서, TypeScript와 Tailwind CSS로 UI를 구성해 유지보수하기 원합니다. | 프론트엔드는 TypeScript와 Tailwind CSS만 사용하는 SPA이며 다른 프레임워크를 사용하지 않습니다. |
| WEB-SQLITE | WEB-FASTIFY | 데이터베이스 선택 | 개발자로서, SQLite를 사용해 가벼운 파일 기반 DB에 저장하고 싶습니다. | 모든 데이터는 SQLite에 저장되며 백엔드가 초기화하고 접근합니다. |
| WEB-SPA-NAV | WEB-TYPESCRIPT | SPA 네비게이션 | 사용자로서, 브라우저 뒤로/앞으로를 자연스럽게 쓰고 싶습니다. | 전체 페이지 리로드 없이 이동하며 브라우저 히스토리를 존중합니다. |
| WEB-ERROR-FREE | WEB-TYPESCRIPT | 오류 없는 탐색 | 사용자로서, 미처리 에러/경고가 없어 견고한 경험을 원합니다. | 사용자 상호작용 중 콘솔 에러/경고가 없습니다. |
| WEB-BROWSER-COMPAT | WEB-TYPESCRIPT | 추가 브라우저 호환 | 사용자로서, 다른 브라우저에서도 사용하고 싶습니다. | 최소 1개 이상의 추가 브라우저에서 정상 동작/표시됩니다. |
| WEB-MULTI-LANG | WEB-TYPESCRIPT | 다국어 지원 | 사용자로서, 선호 언어로 사용하고 싶습니다. | 최소 3개 언어와 언어 전환, 주요 콘텐츠 번역을 제공합니다. |
| WEB-DOCKER | WEB-FASTIFY | 컨테이너 배포 | 운영자로서, 한 번의 명령으로 실행되길 원합니다. | 단일 명령으로 Docker 컨테이너가 빌드/실행되고 모든 서비스가 시작됩니다. |
| SECURITY-PASSWORD-HASH | WEB-FASTIFY, WEB-SQLITE | 안전한 비밀번호 저장 | 사용자로서, 비밀번호가 해시되어 안전하길 원합니다. | 모든 비밀번호는 강력한 알고리즘으로 해시된 후 저장됩니다. |
| SECURITY-INJECTION-XSS | WEB-FASTIFY | 인젝션/XSS 보호 | 사용자로서, 공격으로부터 보호되길 원합니다. | 입력은 서버에서 검증/정제되어 SQL 인젝션과 XSS를 방지합니다. |
| SECURITY-HTTPS-WSS | WEB-FASTIFY | 암호화 전송 | 사용자로서, HTTPS/WSS로 안전한 통신을 원합니다. | 모든 HTTP는 TLS로 제공되고 WebSocket은 wss를 사용합니다. |
| SECURITY-VALIDATION | WEB-FASTIFY, SECURITY-INJECTION-XSS | 서버 측 검증 | 사용자로서, 잘못된 입력이 거부되길 원합니다. | 백엔드는 처리/저장 전에 모든 입력을 검증합니다. |
| SECURITY-AUTH-ROUTES | WEB-FASTIFY, SECURITY-PASSWORD-HASH | 보호된 API 라우트 | 인증 사용자로서, 무단 접근이 차단되길 원합니다. | 라우트는 필요한 경우 인증/인가 체크를 수행합니다. |
| SECURITY-STRONG-HASH | SECURITY-PASSWORD-HASH | 강력한 해시 알고리즘 | 보안 담당으로서, 최신 해시 기준을 원합니다. | 비밀번호는 bcrypt/Argon2 등 강력한 해시를 적절한 비용으로 사용합니다. |
| SECURITY-ENV-VARS | WEB-FASTIFY | 환경 변수 관리 | 개발자로서, 비밀키를 .env로 관리해 노출을 막고 싶습니다. | 모든 민감 키/자격증명은 git에서 제외되는 .env에서 로드됩니다. |
| USER-MGMT-GOOGLE-AUTH | WEB-FASTIFY, SECURITY-HTTPS-WSS, SECURITY-AUTH-ROUTES, SECURITY-ENV-VARS | Google 로그인 | 사용자로서, Google로 빠르게 로그인하고 싶습니다. | Google OAuth가 통합되어 안전한 인증 흐름을 제공합니다. |
| USER-MGMT-REGISTRATION | WEB-FASTIFY, WEB-SQLITE, SECURITY-PASSWORD-HASH | 사용자 등록 | 사용자로서, 안전하게 가입해 계정을 만들고 싶습니다. | 안전한 검증으로 고유한 자격증명을 가진 계정을 생성하고 DB에 저장합니다. |
| USER-MGMT-LOGIN | SECURITY-PASSWORD-HASH, USER-MGMT-REGISTRATION | 표준 로그인 | 등록 사용자로서, 안전하게 로그인하고 싶습니다. | 적절한 세션 관리로 안전하게 인증됩니다. |
| USER-MGMT-2FA-JWT | SECURITY-PASSWORD-HASH, USER-MGMT-REGISTRATION, USER-MGMT-LOGIN | 2FA와 JWT | 사용자로서, 2FA와 안전한 토큰으로 보안을 강화하고 싶습니다. | 2FA는 SMS/앱/이메일로 제공되며 세션은 JWT로 인증/인가됩니다. |
| USER-MGMT-DISPLAY-NAME | USER-MGMT-LOGIN | 표시 이름 선택 | 사용자로서, 토너먼트 참여를 위한 고유 표시 이름을 원합니다. | 표시 이름은 고유성 검증 후 설정/변경 가능합니다. |
| USER-MGMT-PROFILE-UPDATE | USER-MGMT-LOGIN | 프로필 정보 업데이트 | 사용자로서, 프로필을 최신으로 유지하고 싶습니다. | 보안 인터페이스에서 개인정보와 선호도를 수정합니다. |
| USER-MGMT-AVATAR | WEB-SQLITE, SECURITY-VALIDATION, USER-MGMT-LOGIN | 아바타 업로드 | 사용자로서, 아바타로 프로필을 꾸미고 싶습니다. | 파일 검증을 통해 아바타를 업로드하며 없으면 기본 아바타가 제공됩니다. |
| USER-MGMT-FRIENDS | WEB-SQLITE, USER-MGMT-LOGIN, USER-MGMT-DISPLAY-NAME | 친구 시스템 | 사용자로서, 친구 추가와 상태 확인을 원합니다. | 친구 추가 및 온라인/오프라인 상태를 실시간으로 확인합니다. |
| USER-MGMT-MATCH-HISTORY | USER-MGMT-LOGIN, GAME-LOCAL-MP | 경기 기록 | 사용자로서, 경기 기록을 확인하고 싶습니다. | 1v1 경기 기록, 날짜, 상대, 결과를 확인할 수 있습니다. |
| USER-MGMT-PROFILE-STATS | USER-MGMT-LOGIN, USER-MGMT-MATCH-HISTORY | 프로필 통계 | 사용자로서, 프로필에서 통계를 보고 싶습니다. | 승리/패배/승률 등 통계가 표시됩니다. |
| USER-MGMT-DUPLICATE-HANDLING | USER-MGMT-REGISTRATION | 중복 처리 | 사용자로서, 중복 시 명확한 피드백을 원합니다. | 중복 사용자명/이메일을 논리적으로 처리하고 명확한 오류와 제안을 제공합니다. |
| GAME-LOCAL-MP | WEB-FASTIFY, WEB-TYPESCRIPT | 로컬 멀티플레이 | 플레이어로서, 같은 키보드로 친구와 Pong을 즐기고 싶습니다. | 두 플레이어가 같은 키보드로 패들을 조작하며 브라우저에서 실시간 플레이합니다. |
| GAME-PLAYER-REG | WEB-FASTIFY, WEB-TYPESCRIPT | 플레이어 등록 | 참가자로서, 토너먼트 시작 시 닉네임을 입력하고 싶습니다. | 각 플레이어는 토너먼트 시작 시 고유한 닉네임을 입력하며 새 토너먼트마다 초기화됩니다. |
| GAME-TOURNAMENT | GAME-LOCAL-MP, GAME-PLAYER-REG | 토너먼트 | 경쟁자로서, 여러 플레이어가 연속으로 플레이하는 토너먼트를 원합니다. | 브래킷/큐로 경기 순서와 참가자를 표시하고 다음 경기를 안내합니다. |
| GAME-MATCHMAKING | GAME-TOURNAMENT | 매치메이킹 안내 | 관전자으로서, 다음 경기를 알고 싶습니다. | 시스템이 자동으로 경기를 편성하고 현재/다음 플레이어를 표시합니다. |
| GAME-PADDLE-SPEED | GAME-LOCAL-MP | 패들 속도 일치 | 플레이어로서, AI 포함 패들 속도가 같아 공정하길 원합니다. | 모든 조건에서 인간/AI 패들 속도가 동일합니다. |
| GAME-PONG-MECHANICS | GAME-LOCAL-MP | Pong 메커니즘 | 플레이어로서, 1972 Pong의 느낌을 원합니다. | 공 이동, 점수, 조작이 원작 Pong을 재현합니다. |
| GAME-SERVER-LOGIC | WEB-FASTIFY, WEB-SQLITE, GAME-PONG-MECHANICS | 서버 게임 로직 | 개발자로서, 게임 로직이 서버에 있어 일관되길 원합니다. | 서버는 충돌 감지, 점수, 상호작용을 실시간 업데이트로 처리합니다. |
| GAME-API-ENDPOINTS | GAME-SERVER-LOGIC, SECURITY-AUTH-ROUTES | 게임 API 구현 | 개발자로서, 외부 클라이언트가 Pong과 상호작용할 API를 원합니다. | RESTful API는 초기화, 컨트롤, 상태 조회, 매치 관리를 인증과 함께 제공합니다. |
| GAME-CLI-SUPPORT | GAME-API-ENDPOINTS, GAME-SERVER-LOGIC | CLI 지원 | 개발자로서, 웹 없이 테스트 가능한 CLI를 원합니다. | CLI는 테스트/관리 목적의 API 호출을 허용합니다. |
| GAME-STATE-MANAGEMENT | GAME-SERVER-LOGIC, WEB-SQLITE | 실시간 상태 관리 | 플레이어로서, 빠르고 즉각적인 게임을 원합니다. | 서버는 게임 상태를 실시간으로 동기화하고 지연을 최소화하며 DB에 저장합니다. |
| GAME-WEB-INTEGRATION | GAME-API-ENDPOINTS, WEB-TYPESCRIPT, GAME-STATE-MANAGEMENT | 웹 통합 | 사용자로서, 웹에서 서버측 Pong을 부드럽게 즐기고 싶습니다. | 웹 UI는 서버 API와 통합되어 클라이언트와 같은 반응성을 제공합니다. |
| AI-OPPONENT | GAME-LOCAL-MP, GAME-PADDLE-SPEED | 예측형 AI 상대 | 솔로 플레이어로서, 연습용으로 도전적인 AI를 원합니다. | AI는 1Hz로 입력을 시뮬레이트하고 A*를 제외한 알고리즘으로 적응적/전략적으로 승리합니다. |
| POLICY-LIBRARY-CONSTRAINTS | None | 라이브러리 사용 제한 | 개발자로서, 라이브러리 사용 기준이 명확하길 원합니다. | 전체 기능 솔루션은 금지이며, 단순한 소규모 작업용 라이브러리만 허용됩니다. |
| POLICY-MODULE-GUIDELINES | POLICY-LIBRARY-CONSTRAINTS | 모듈 가이드라인 | 개발자로서, 모듈 구현이 요구사항과 일치하길 원합니다. | 모든 모듈 구현은 지정된 제약과 보안/기술 요구사항을 준수합니다. |

---

[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# 👤 ユーザー API サマリー (Fastify プラグイン)

このプラグインは以下のユーザー関連機能を提供します:

* ユーザー登録 (アバターアップロード対応)
* ローカルログイン (2FA 連携)
* ログアウト (Cookie クリアとトークン失効)

---

## 📌 `POST /register`

**説明**:
フォームデータで新しいユーザーを登録します。メール、パスワード、名前、アバターファイルを受け取ります。

### ✅ リクエスト

* **認証不要**
* **Content-Type**: `multipart/form-data`

| Field      | Type   | Required | Description              |
| ---------- | ------ | -------- | ------------------------ |
| `email`    | string | ✅        | User's email             |
| `password` | string | ✅        | User's password          |
| `name`     | string | ✅        | Display name             |
| `avatar`   | file   | ✅        | Avatar image file upload |

### ✅ レスポンス

* **200 OK** – バリデーション失敗

```json
{
  "success": false,
  "msg": "Validation error message"
}
```

* **201 Created**

```json
{
  "msg": "Registration completed successfully."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during registration."
}
```

### 🧩 注釈

* メールと名前の重複を検証します
* アバターを設定ディレクトリに保存します
* パスワードは保存前に安全にハッシュ化されます
* ステータスはデフォルトで `false` に設定されます

---

## 📌 `POST /local`

**説明**:
ローカル認証情報でユーザーを認証します。2FA が有効な場合、OTP 検証用の一時トークンを返します。

### ✅ リクエスト

```json
{
  "email": "user@example.com",
  "password": "yourpassword"
}
```

### ✅ レスポンス

* **200 OK**

  * 2FA **不要**の場合:

  ```json
  {
    "success": true,
    "msg": "Login successful.",
    "data": {
      "token": "access-token"
    }
  }
  ```

  ```json
  {
    "success": true,
    "msg": "Successfully logged in. Your previous session has been terminated.':'Successfully logged in.",
    "data": {
      "token": "access-token"
    }
  }
  ```

  * 2FA **必要**の場合:

  ```json
  {
    "success": true,
    "requires2FA": true,
    "msg": "Two-factor authentication is required.",
    "data": {
      "token": "temporary-token"
    }
  }
  ```

* **401 Unauthorized**

```json
{
  "msg": "Email or password is incorrect."
}
```

* **409 Conflict**

```json
{
  "msg": "Conflict error."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during login."
}
```

### 🧩 注釈

* ユーザーの存在と provider を確認します
* パスワード一致を検証します
* `generateTmpTokenFor2FA()` で 2FA 必要性を判断します
* 2FA が不要な場合は `loginManager.login()` を呼び出します

---

## 📌 `POST /logout`

**説明**:
認証済みユーザーをログアウトします。リフレッシュトークン Cookie を検証し、トークンを失効させてセッションをクリアします。

### ✅ リクエスト

* **認証必須** (`authenticate`)
* **必須 Cookie**: `refresh_token`
* **Authorization ヘッダー** 必須: `Bearer <access-token>`

### ✅ レスポンス

* **200 OK**

```json
{
  "success": true,
  "msg": "Successfully logged out."
}
```

* **401 Unauthorized**

```json
{
  "msg": "Invalid or expired token."
}
```

* **404 Not Found**

```json
{
  "msg": "User not found."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during logout."
}
```

### 🧩 注釈

* Cookie のリフレッシュトークンを DB のハッシュトークンと比較します
* Google OAuth2 でログインしている場合はリフレッシュトークンを失効させます
* DB からサーバートークンと一時 2FA トークンを削除します
* `clearCookie()` を呼び出してクライアントから Cookie を削除します
* ユーザーステータスを `false` に更新します

---

## 🔧 内部コンポーネント サマリー

| Component                   | 目的                                         |
| --------------------------- | ----------------------------------------------- |
| `usersRepository`           | users テーブルの CRUD 処理                    |
| `userProfilesRepository`    | 表示名、アバター、ステータス管理   |
| `userTokensRepository`      | リフレッシュトークン保存 (サーバー + Google)         |
| `passwordManager`           | パスワードとトークンのハッシュ/比較        |
| `tmpTokenRepository`        | 2FA ログインフローの一時トークン保存 |
| `loginManager`              | アクセス/リフレッシュ JWT トークン発行                |
| `googleOAuth2Manager`       | Google リフレッシュトークンの失効                   |
| `authenticate`              | 有効なアクセストークンを検証する認証ミドルウェア    |
| `saveFile()`                | ファイル保存 (アバター)                    |
| `isValidRegisterFormData()` | ユーザー登録フォームの検証         |

---

## English

# 👤 User API Summary (Fastify Plugin)

This plugin provides user-related functionality including:

* User Registration (with avatar upload)
* Local Login (with 2FA integration)
* Logout (with cookie clearing and token revocation)

---

## 📌 `POST /register`

**Description**:
Registers a new user using form-data. Accepts email, password, name, and avatar file.

### ✅ Request

* **No authentication required**
* **Content-Type**: `multipart/form-data`

| Field      | Type   | Required | Description              |
| ---------- | ------ | -------- | ------------------------ |
| `email`    | string | ✅        | User's email             |
| `password` | string | ✅        | User's password          |
| `name`     | string | ✅        | Display name             |
| `avatar`   | file   | ✅        | Avatar image file upload |

### ✅ Response

* **200 OK** – Validation failed

```json
{
  "success": false,
  "msg": "Validation error message"
}
```

* **201 Created**

```json
{
  "msg": "Registration completed successfully."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during registration."
}
```

### 🧩 Notes

* Validates for duplicate email and name
* Saves avatar to configured directory
* Password is securely hashed before saving
* Status is set to `false` by default

---

## 📌 `POST /local`

**Description**:
Authenticates a user using local credentials. If 2FA is enabled, returns a temporary token for OTP validation.

### ✅ Request

```json
{
  "email": "user@example.com",
  "password": "yourpassword"
}
```

### ✅ Response

* **200 OK**

  * If 2FA is **not required**:

  ```json
  {
    "success": true,
    "msg": "Login successful.",
    "data": {
      "token": "access-token"
    }
  }
  ```

  ```json
  {
    "success": true,
    "msg": "Successfully logged in. Your previous session has been terminated.':'Successfully logged in.",
    "data": {
      "token": "access-token"
    }
  }
  ```

  * If 2FA **is required**:

  ```json
  {
    "success": true,
    "requires2FA": true,
    "msg": "Two-factor authentication is required.",
    "data": {
      "token": "temporary-token"
    }
  }
  ```

* **401 Unauthorized**

```json
{
  "msg": "Email or password is incorrect."
}
```

* **409 Conflict**

```json
{
  "msg": "Conflict error."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during login."
}
```

### 🧩 Notes

* Checks for existence of user and provider type
* Verifies password match
* Invokes `generateTmpTokenFor2FA()` to determine if 2FA is needed
* Calls `loginManager.login()` if no 2FA required

---

## 📌 `POST /logout`

**Description**:
Logs out an authenticated user. Validates refresh token cookie, revokes tokens, and clears session.

### ✅ Request

* **Authentication required** (`authenticate`)
* **Required cookie**: `refresh_token`
* **Authorization header** required: `Bearer <access-token>`

### ✅ Response

* **200 OK**

```json
{
  "success": true,
  "msg": "Successfully logged out."
}
```

* **401 Unauthorized**

```json
{
  "msg": "Invalid or expired token."
}
```

* **404 Not Found**

```json
{
  "msg": "User not found."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during logout."
}
```

### 🧩 Notes

* Compares refresh token from cookie with hashed token in DB
* If user used Google OAuth2, the refresh token is revoked
* Deletes server tokens and temporary 2FA tokens from DB
* Calls `clearCookie()` to remove cookie from client
* Updates user status to `false`

---

## 🔧 Internal Components Summary

| Component                   | Purpose                                         |
| --------------------------- | ----------------------------------------------- |
| `usersRepository`           | Handles CRUD for users table                    |
| `userProfilesRepository`    | Manages display name, avatar, and status info   |
| `userTokensRepository`      | Stores refresh tokens (server + Google)         |
| `passwordManager`           | Hashes and compares passwords and tokens        |
| `tmpTokenRepository`        | Stores temporary tokens used for 2FA login flow |
| `loginManager`              | Issues access/refresh JWT tokens                |
| `googleOAuth2Manager`       | Revokes Google refresh tokens                   |
| `authenticate`              | Auth middleware to ensure valid access token    |
| `saveFile()`                | Handles file saving (avatar)                    |
| `isValidRegisterFormData()` | Validates user registration form fields         |

---

## 한글

# 👤 User API 요약 (Fastify 플러그인)

이 플러그인은 다음 사용자 관련 기능을 제공합니다:

* 사용자 회원가입 (아바타 업로드 포함)
* 로컬 로그인 (2FA 연동)
* 로그아웃 (쿠키 제거 및 토큰 폐기)

---

## 📌 `POST /register`

**설명**:
form-data로 신규 사용자를 등록합니다. 이메일, 비밀번호, 이름, 아바타 파일을 받습니다.

### ✅ 요청

* **인증 불필요**
* **Content-Type**: `multipart/form-data`

| Field      | Type   | Required | Description              |
| ---------- | ------ | -------- | ------------------------ |
| `email`    | string | ✅        | User's email             |
| `password` | string | ✅        | User's password          |
| `name`     | string | ✅        | Display name             |
| `avatar`   | file   | ✅        | Avatar image file upload |

### ✅ 응답

* **200 OK** – 검증 실패

```json
{
  "success": false,
  "msg": "Validation error message"
}
```

* **201 Created**

```json
{
  "msg": "Registration completed successfully."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during registration."
}
```

### 🧩 참고

* 이메일과 이름 중복을 검증합니다
* 아바타를 설정된 디렉토리에 저장합니다
* 비밀번호는 저장 전에 안전하게 해시 처리합니다
* 상태는 기본값으로 `false` 로 설정됩니다

---

## 📌 `POST /local`

**설명**:
로컬 인증 정보로 사용자를 인증합니다. 2FA가 활성화된 경우 OTP 검증용 임시 토큰을 반환합니다.

### ✅ 요청

```json
{
  "email": "user@example.com",
  "password": "yourpassword"
}
```

### ✅ 응답

* **200 OK**

  * 2FA **불필요**:

  ```json
  {
    "success": true,
    "msg": "Login successful.",
    "data": {
      "token": "access-token"
    }
  }
  ```

  ```json
  {
    "success": true,
    "msg": "Successfully logged in. Your previous session has been terminated.':'Successfully logged in.",
    "data": {
      "token": "access-token"
    }
  }
  ```

  * 2FA **필요**:

  ```json
  {
    "success": true,
    "requires2FA": true,
    "msg": "Two-factor authentication is required.",
    "data": {
      "token": "temporary-token"
    }
  }
  ```

* **401 Unauthorized**

```json
{
  "msg": "Email or password is incorrect."
}
```

* **409 Conflict**

```json
{
  "msg": "Conflict error."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during login."
}
```

### 🧩 참고

* 사용자 존재 여부와 provider 타입을 확인합니다
* 비밀번호 일치 여부를 검증합니다
* `generateTmpTokenFor2FA()` 로 2FA 필요 여부를 판단합니다
* 2FA가 필요 없으면 `loginManager.login()` 을 호출합니다

---

## 📌 `POST /logout`

**설명**:
인증된 사용자를 로그아웃합니다. 리프레시 토큰 쿠키를 검증하고 토큰을 폐기한 뒤 세션을 정리합니다.

### ✅ 요청

* **인증 필요** (`authenticate`)
* **필수 쿠키**: `refresh_token`
* **Authorization 헤더** 필요: `Bearer <access-token>`

### ✅ 응답

* **200 OK**

```json
{
  "success": true,
  "msg": "Successfully logged out."
}
```

* **401 Unauthorized**

```json
{
  "msg": "Invalid or expired token."
}
```

* **404 Not Found**

```json
{
  "msg": "User not found."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during logout."
}
```

### 🧩 참고

* 쿠키의 리프레시 토큰을 DB의 해시 토큰과 비교합니다
* Google OAuth2 사용자일 경우 리프레시 토큰을 폐기합니다
* DB에서 서버 토큰과 임시 2FA 토큰을 삭제합니다
* `clearCookie()` 로 클라이언트 쿠키를 제거합니다
* 사용자 상태를 `false` 로 업데이트합니다

---

## 🔧 내부 컴포넌트 요약

| Component                   | 목적                                         |
| --------------------------- | ----------------------------------------------- |
| `usersRepository`           | users 테이블 CRUD 처리                    |
| `userProfilesRepository`    | 표시 이름, 아바타, 상태 관리   |
| `userTokensRepository`      | 리프레시 토큰 저장 (서버 + Google)         |
| `passwordManager`           | 비밀번호 및 토큰 해시/비교        |
| `tmpTokenRepository`        | 2FA 로그인 플로우 임시 토큰 저장 |
| `loginManager`              | access/refresh JWT 토큰 발급                |
| `googleOAuth2Manager`       | Google 리프레시 토큰 폐기                   |
| `authenticate`              | 유효한 액세스 토큰 검증 인증 미들웨어    |
| `saveFile()`                | 파일 저장 (아바타)                    |
| `isValidRegisterFormData()` | 사용자 등록 폼 검증         |

---

[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# 👤 Google OAuth2 API サマリー (Fastify プラグイン)

このプラグインは、以下を含む Google OAuth2 ログイン機能を提供します:

* Google OAuth2 同意画面へのリダイレクト
* Google OAuth2 コールバック処理 (ユーザーのログイン または 登録)

---

## 📌 `GET /google`

**説明**:
クライアントを Google の OAuth2 認可ページにリダイレクトします。

### ✅ リクエスト

* 認証不要
* パラメータなし

### ✅ レスポンス

* **302 Redirect** – Google OAuth2 同意ページへのリダイレクト
* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during Google login redirection."
}
```

### 🧩 注釈

* `googleOAuth2Manager.getGoogleOAuthUrl()` を使用してリダイレクト URL を生成します。
* 1 分あたり 5 リクエストに制限されています。

---

## 📌 `GET /google/callback`

**説明**:
OAuth2 コールバックを処理します。認可コードをトークンに交換し、Google プロフィールを取得し、ユーザーをログインまたは登録します。

### ✅ リクエスト

* クエリパラメータ:

| Name | Type   | Required | Description                    |
| ---- | ------ | -------- | ------------------------------ |
| code | string | ✅        | Google からの認可コード |

### ✅ レスポンス

* **200 OK** – ユーザー名が既に使用されている場合:

```json
{
  "success": false,
  "msg": "This name is already registered."
}
```

* **302 Redirect** – ログイン成功 (`loginManager.login()` により内部的に処理)

* **409 Conflict** – メールが別のプロバイダーで登録されている場合:

```json
{
  "msg": "This email is already registered."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during OAuth2 callback."
}
```

### 🧩 注釈

* `googleOAuth2Manager.getTokenFromCode()` を使用してコードをアクセス トークンと更新トークンに交換します。
* Google API 経由でユーザー プロフィールを取得します。
* メールが存在しない場合:

  * ユーザー名が既に登録されているかチェックします。登録されている場合は拒否します。
  * 新しいユーザーとプロフィールを作成し、アバター画像をダウンロードします。
  * `loginManager.login()` を使用してユーザーをログインします。
* メールが存在する場合:

  * プロバイダーが Google でない場合は拒否します。
  * プロバイダーが Google の場合はユーザーをログインします。

---

## 🔧 内部コンポーネント サマリー

| Component                | 目的                                                   |
| ------------------------ | -------------------------------------------------------- |
| `googleOAuth2Manager`    | OAuth2 URL 生成とトークン/プロフィール取得を処理 |
| `usersRepository`        | ユーザー データの CRUD 操作 |
| `userProfilesRepository` | ユーザー プロフィール管理 (名前、アバター、ステータス) |
| `loginManager`           | ログイン処理、トークン発行 |
| `downloadImageFromUrl()` | アバター画像をダウンロードして保存 |

---

## English

# 👤 Google OAuth2 API Summary (Fastify Plugin)

This plugin provides Google OAuth2 login functionality including:

* Redirecting to Google OAuth2 consent screen
* Handling Google OAuth2 callback to login or register user

---

## 📌 `GET /google`

**Description**:
Redirects the client to Google’s OAuth2 authorization page.

### ✅ Request

* No authentication required
* No parameters

### ✅ Response

* **302 Redirect** – Redirect to Google OAuth2 consent page
* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during Google login redirection."
}
```

### 🧩 Notes

* Uses `googleOAuth2Manager.getGoogleOAuthUrl()` to generate the redirect URL.
* Rate limited to 5 requests per minute.

---

## 📌 `GET /google/callback`

**Description**:
Processes the OAuth2 callback by exchanging authorization code for tokens, retrieving Google profile, and logging in or registering the user.

### ✅ Request

* Query parameters:

| Name | Type   | Required | Description                    |
| ---- | ------ | -------- | ------------------------------ |
| code | string | ✅        | Authorization code from Google |

### ✅ Response

* **200 OK** – If the username is already taken:

```json
{
  "success": false,
  "msg": "This name is already registered."
}
```

* **302 Redirect** – Successful login (handled internally by `loginManager.login()`)

* **409 Conflict** – Email registered with a different provider:

```json
{
  "msg": "This email is already registered."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during OAuth2 callback."
}
```

### 🧩 Notes

* Exchanges the code for access and refresh tokens using `googleOAuth2Manager.getTokenFromCode()`.
* Fetches user profile via Google API.
* If the email does not exist:

  * Checks if the name is already registered; rejects if yes.
  * Creates new user and profile, downloads avatar image.
  * Logs in user via `loginManager.login()`.
* If the email exists:

  * Rejects if provider is not Google.
  * Logs in user if provider is Google.

---

## 🔧 Internal Components Summary

| Component                | Purpose                                                  |
| ------------------------ | -------------------------------------------------------- |
| `googleOAuth2Manager`    | Handles OAuth2 URL generation and token/profile fetching |
| `usersRepository`        | User data CRUD operations                                |
| `userProfilesRepository` | User profile management (name, avatar, status)           |
| `loginManager`           | Login handling, token issuance                           |
| `downloadImageFromUrl()` | Downloads and saves avatar image                         |

---

## 한글

# 👤 Google OAuth2 API 요약 (Fastify 플러그인)

이 플러그인은 다음을 포함한 Google OAuth2 로그인 기능을 제공합니다:

* Google OAuth2 동의 화면으로 리다이렉트
* Google OAuth2 콜백 처리 (사용자 로그인 또는 회원가입)

---

## 📌 `GET /google`

**설명**:
클라이언트를 Google OAuth2 인증 페이지로 리다이렉트합니다.

### ✅ 요청

* 인증 불필요
* 파라미터 없음

### ✅ 응답

* **302 Redirect** – Google OAuth2 동의 페이지로 리다이렉트
* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during Google login redirection."
}
```

### 🧩 참고

* `googleOAuth2Manager.getGoogleOAuthUrl()` 를 사용해 리다이렉트 URL을 생성합니다.
* 분당 5회 요청으로 제한됩니다.

---

## 📌 `GET /google/callback`

**설명**:
OAuth2 콜백을 처리합니다. 인가 코드를 토큰으로 교환하고 Google 프로필을 가져온 뒤, 사용자를 로그인하거나 등록합니다.

### ✅ 요청

* 쿼리 파라미터:

| Name | Type   | Required | Description                    |
| ---- | ------ | -------- | ------------------------------ |
| code | string | ✅        | Google에서 받은 인가 코드 |

### ✅ 응답

* **200 OK** – 사용자명이 이미 사용 중인 경우:

```json
{
  "success": false,
  "msg": "This name is already registered."
}
```

* **302 Redirect** – 로그인 성공 (`loginManager.login()` 에 의해 내부 처리)

* **409 Conflict** – 이메일이 다른 provider로 이미 등록된 경우:

```json
{
  "msg": "This email is already registered."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred during OAuth2 callback."
}
```

### 🧩 참고

* `googleOAuth2Manager.getTokenFromCode()` 로 코드 교환 후 access/refresh 토큰을 발급합니다.
* Google API로 사용자 프로필을 조회합니다.
* 이메일이 존재하지 않는 경우:

  * 사용자명이 이미 등록되어 있는지 확인하고, 등록되어 있으면 거부합니다.
  * 신규 사용자와 프로필을 생성하고 아바타 이미지를 다운로드합니다.
  * `loginManager.login()` 으로 로그인 처리합니다.
* 이메일이 존재하는 경우:

  * provider가 Google이 아니면 거부합니다.
  * provider가 Google이면 로그인 처리합니다.

---

## 🔧 내부 컴포넌트 요약

| Component                | 목적                                                     |
| ------------------------ | -------------------------------------------------------- |
| `googleOAuth2Manager`    | OAuth2 URL 생성과 토큰/프로필 조회 처리                  |
| `usersRepository`        | 사용자 데이터 CRUD 처리                                  |
| `userProfilesRepository` | 사용자 프로필 관리 (이름, 아바타, 상태)                  |
| `loginManager`           | 로그인 처리 및 토큰 발급                                 |
| `downloadImageFromUrl()` | 아바타 이미지 다운로드 및 저장                           |

---

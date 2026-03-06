[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# 🔐 2FA API サマリー (Fastify プラグイン)

このプラグインは、以下のユーザー向け 2FA 機能を提供します:

* 2FA 初期化 (QR コード + シークレット + 一時トークン)
* 2FA 有効化
* OTP トークン検証
* 2FA 無効化

---

## 📌 `POST /2fa/enable/init`

**説明**:
認証済みユーザーに対して QR コード、シークレット、一時トークンのハッシュを生成して 2FA セットアップを初期化します。

### ✅ リクエスト

* **認証必須** (`authenticate`)
* ボディなし

### ✅ レスポンス

* **200 OK**

```json
{
  "success": true,
  "msg": "QR code for 2FA setup has been generated.",
  "data": {
    "qrCodeUrl": "data:image/png;base64,...",
    "secret": "xxxxxxxxxxxxxxxx",
    "token": "temp-token"
  }
}
```

* **401 Unauthorized**

```json
{ "msg": "Unauthorized" }
```

* **404 Not Found**

```json
{ "msg": "User not found." }
```

* **409 Conflict**

```json
{ "msg": "This account already has 2FA enabled. Please disable it before setting up again." }
```

* **500 Internal Server Error**

```json
{ "msg": "An internal server error occurred during 2FA setup." }
```

---

## 📌 `POST /2fa/enable`

**説明**:
OTP コードとハッシュ化された一時トークンを検証し、認証済みユーザーの 2FA を有効化します。

### ✅ リクエスト

```json
{
  "token": "123456",
  "tmpToken": "temp-token"
}
```

* **認証必須**
* **OTP + 一時トークン必須**

### ✅ レスポンス

* **200 OK**

```json
{
  "success": true,
  "msg": "2FA has been enabled successfully."
}
```

* **401 Unauthorized**

```json
{ "msg": "Unauthorized" }
```

* **404 Not Found**

```json
{ "msg": "User not found." }
```

* **409 Conflict**

```json
{ "msg": "This account already has 2FA enabled. Please disable it before setting up again." }
```

* **500 Internal Server Error**

```json
{ "msg": "An internal server error occurred during 2FA setup." }
```

---

## 📌 `POST /2fa`

**説明**:
ログイン時に OTP とハッシュ化された一時トークンを検証し、アクセストークンを発行します。

### ✅ リクエスト

```json
{
  "token": "123456",
  "tmpToken": "temp-token"
}
```

### ✅ レスポンス

* **200 OK**

```json
{
  "success": true,
  "msg": "Successfully logged in.",
  "data": {
    "token": "<access-token>"
  }
}
```

```json
{
  "success": true,
  "msg": "Successfully logged in. Your previous session has been terminated.':'Successfully logged in.",
  "data": {
    "token": "<access-token>"
  }
}
```

* **401 Unauthorized**

```json
{ "msg": "Unauthorized" }
```

* **404 Not Found**

```json
{ "msg": "User not found." }
```

* **409 Conflict**

```json
{ "msg": "2FA not enabled." }
```

* **500 Internal Server Error**

```json
{ "msg": "An internal server error occurred." }
```

---

## 📌 `POST /2fa/disable`

**説明**:
リアルタイム OTP を使用して、認証済みユーザーの 2FA を無効化します (一時トークンは使用しません)。

### ✅ リクエスト

```json
{
  "token": "123456"
}
```

* **認証必須**
* **OTP のみ必須 (tmpToken 不要)**

### ✅ レスポンス

* **200 OK**

```json
{
  "success": true,
  "msg": "2FA has been disabled successfully."
}
```

* **401 Unauthorized**

```json
{ "msg": "Unauthorized" }
```

* **404 Not Found**

```json
{ "msg": "User not found." }
```

* **409 Conflict**

```json
{ "msg": "This account already has 2FA disabled. Please enable it before setting up again." }
```

* **500 Internal Server Error**

```json
{ "msg": "An internal server error occurred during 2FA setup." }
```

---

## 🔧 内部コンポーネント サマリー

| Component                                      | 目的                                        |
| ---------------------------------------------- | ---------------------------------------------- |
| `authenticate`                                 | ユーザーがログイン済みかを検証           |
| `verify2FATokenWithTmpToken`                   | OTP + 平文の一時トークン検証          |
| `verify2FATokenWithHashedTmpToken`             | OTP + ハッシュ化された一時トークン検証         |
| `verify2FATokenWithoutTmpToken`                | OTP のみ検証 (一時トークンなし)        |
| `twoFAManager.init2FA()`                       | QR コード、シークレット、一時トークン生成 |
| `twoFAManager.cleanExpired2FA()`               | 期限切れの一時トークン削除               |
| `loginManager.login()`                         | ログイン後にアクセストークン発行                |
| `user2FARepository`                            | 2FA 関連 DB 操作へのアクセス            |

---

## English

# 🔐 2FA API Summary (Fastify Plugin)

This plugin provides Two-Factor Authentication (2FA) functionality for users, including:

* Initializing 2FA (QR code + secret + temporary token)
* Enabling 2FA
* Verifying OTP token
* Disabling 2FA

---

## 📌 `POST /2fa/enable/init`

**Description**:
Initializes 2FA setup by generating a QR code, a secret, and a hashed temporary token for the authenticated user.

### ✅ Request

* **Authentication required** (`authenticate`)
* No body

### ✅ Response

* **200 OK**

```json
{
  "success": true,
  "msg": "QR code for 2FA setup has been generated.",
  "data": {
    "qrCodeUrl": "data:image/png;base64,...",
    "secret": "xxxxxxxxxxxxxxxx",
    "token": "temp-token"
  }
}
```

* **401 Unauthorized**

```json
{ "msg": "Unauthorized" }
```

* **404 Not Found**

```json
{ "msg": "User not found." }
```

* **409 Conflict**

```json
{ "msg": "This account already has 2FA enabled. Please disable it before setting up again." }
```

* **500 Internal Server Error**

```json
{ "msg": "An internal server error occurred during 2FA setup." }
```

---

## 📌 `POST /2fa/enable`

**Description**:
Validates the OTP code and hashed temporary token, and enables 2FA for the authenticated user.

### ✅ Request

```json
{
  "token": "123456",
  "tmpToken": "temp-token"
}
```

* **Authentication required**
* **OTP + temporary token required**

### ✅ Response

* **200 OK**

```json
{
  "success": true,
  "msg": "2FA has been enabled successfully."
}
```

* **401 Unauthorized**

```json
{ "msg": "Unauthorized" }
```

* **404 Not Found**

```json
{ "msg": "User not found." }
```

* **409 Conflict**

```json
{ "msg": "This account already has 2FA enabled. Please disable it before setting up again." }
```

* **500 Internal Server Error**

```json
{ "msg": "An internal server error occurred during 2FA setup." }
```

---

## 📌 `POST /2fa`

**Description**:
Verifies the OTP and hashed temporary token during login and issues an access token.

### ✅ Request

```json
{
  "token": "123456",
  "tmpToken": "temp-token"
}
```

### ✅ Response

* **200 OK**

```json
{
  "success": true,
  "msg": "Successfully logged in.",
  "data": {
    "token": "<access-token>"
  }
}
```

```json
{
  "success": true,
  "msg": "Successfully logged in. Your previous session has been terminated.':'Successfully logged in.",
  "data": {
    "token": "<access-token>"
  }
}
```

* **401 Unauthorized**

```json
{ "msg": "Unauthorized" }
```

* **404 Not Found**

```json
{ "msg": "User not found." }
```

* **409 Conflict**

```json
{ "msg": "2FA not enabled." }
```

* **500 Internal Server Error**

```json
{ "msg": "An internal server error occurred." }
```

---

## 📌 `POST /2fa/disable`

**Description**:
Disables 2FA for the authenticated user using a real-time OTP (no temporary token used).

### ✅ Request

```json
{
  "token": "123456"
}
```

* **Authentication required**
* **OTP only required (no tmpToken)**

### ✅ Response

* **200 OK**

```json
{
  "success": true,
  "msg": "2FA has been disabled successfully."
}
```

* **401 Unauthorized**

```json
{ "msg": "Unauthorized" }
```

* **404 Not Found**

```json
{ "msg": "User not found." }
```

* **409 Conflict**

```json
{ "msg": "This account already has 2FA disabled. Please enable it before setting up again." }
```

* **500 Internal Server Error**

```json
{ "msg": "An internal server error occurred during 2FA setup." }
```

---

## 🔧 Internal Components Summary

| Component                                      | Purpose                                        |
| ---------------------------------------------- | ---------------------------------------------- |
| `authenticate`                                 | Validates that the user is logged in           |
| `verify2FATokenWithTmpToken`                   | Validates OTP + plain temporary token          |
| `verify2FATokenWithHashedTmpToken`             | Validates OTP + hashed temporary token         |
| `verify2FATokenWithoutTmpToken`                | Validates OTP only (no temporary token)        |
| `twoFAManager.init2FA()`                       | Generates QR code, secret, and temporary token |
| `twoFAManager.cleanExpired2FA()`               | Deletes expired temporary tokens               |
| `loginManager.login()`                         | Issues access token after login                |
| `user2FARepository`                            | Access to 2FA-related DB operations            |

---

## 한글

# 🔐 2FA API 요약 (Fastify 플러그인)

이 플러그인은 다음 2FA 기능을 제공합니다:

* 2FA 초기화 (QR 코드 + 시크릿 + 임시 토큰)
* 2FA 활성화
* OTP 토큰 검증
* 2FA 비활성화

---

## 📌 `POST /2fa/enable/init`

**설명**:
인증된 사용자에 대해 QR 코드, 시크릿, 임시 토큰 해시를 생성하여 2FA 설정을 초기화합니다.

### ✅ 요청

* **인증 필요** (`authenticate`)
* 바디 없음

### ✅ 응답

* **200 OK**

```json
{
  "success": true,
  "msg": "QR code for 2FA setup has been generated.",
  "data": {
    "qrCodeUrl": "data:image/png;base64,...",
    "secret": "xxxxxxxxxxxxxxxx",
    "token": "temp-token"
  }
}
```

* **401 Unauthorized**

```json
{ "msg": "Unauthorized" }
```

* **404 Not Found**

```json
{ "msg": "User not found." }
```

* **409 Conflict**

```json
{ "msg": "This account already has 2FA enabled. Please disable it before setting up again." }
```

* **500 Internal Server Error**

```json
{ "msg": "An internal server error occurred during 2FA setup." }
```

---

## 📌 `POST /2fa/enable`

**설명**:
OTP 코드와 해시된 임시 토큰을 검증하고 인증된 사용자의 2FA를 활성화합니다.

### ✅ 요청

```json
{
  "token": "123456",
  "tmpToken": "temp-token"
}
```

* **인증 필요**
* **OTP + 임시 토큰 필요**

### ✅ 응답

* **200 OK**

```json
{
  "success": true,
  "msg": "2FA has been enabled successfully."
}
```

* **401 Unauthorized**

```json
{ "msg": "Unauthorized" }
```

* **404 Not Found**

```json
{ "msg": "User not found." }
```

* **409 Conflict**

```json
{ "msg": "This account already has 2FA enabled. Please disable it before setting up again." }
```

* **500 Internal Server Error**

```json
{ "msg": "An internal server error occurred during 2FA setup." }
```

---

## 📌 `POST /2fa`

**설명**:
로그인 시 OTP와 해시된 임시 토큰을 검증하고 액세스 토큰을 발급합니다.

### ✅ 요청

```json
{
  "token": "123456",
  "tmpToken": "temp-token"
}
```

### ✅ 응답

* **200 OK**

```json
{
  "success": true,
  "msg": "Successfully logged in.",
  "data": {
    "token": "<access-token>"
  }
}
```

```json
{
  "success": true,
  "msg": "Successfully logged in. Your previous session has been terminated.':'Successfully logged in.",
  "data": {
    "token": "<access-token>"
  }
}
```

* **401 Unauthorized**

```json
{ "msg": "Unauthorized" }
```

* **404 Not Found**

```json
{ "msg": "User not found." }
```

* **409 Conflict**

```json
{ "msg": "2FA not enabled." }
```

* **500 Internal Server Error**

```json
{ "msg": "An internal server error occurred." }
```

---

## 📌 `POST /2fa/disable`

**설명**:
실시간 OTP로 인증된 사용자의 2FA를 비활성화합니다 (임시 토큰 사용 없음).

### ✅ 요청

```json
{
  "token": "123456"
}
```

* **인증 필요**
* **OTP만 필요 (tmpToken 불필요)**

### ✅ 응답

* **200 OK**

```json
{
  "success": true,
  "msg": "2FA has been disabled successfully."
}
```

* **401 Unauthorized**

```json
{ "msg": "Unauthorized" }
```

* **404 Not Found**

```json
{ "msg": "User not found." }
```

* **409 Conflict**

```json
{ "msg": "This account already has 2FA disabled. Please enable it before setting up again." }
```

* **500 Internal Server Error**

```json
{ "msg": "An internal server error occurred during 2FA setup." }
```

---

## 🔧 내부 컴포넌트 요약

| Component                                      | 목적                                        |
| ---------------------------------------------- | ---------------------------------------------- |
| `authenticate`                                 | 로그인 여부를 검증           |
| `verify2FATokenWithTmpToken`                   | OTP + 평문 임시 토큰 검증          |
| `verify2FATokenWithHashedTmpToken`             | OTP + 해시된 임시 토큰 검증         |
| `verify2FATokenWithoutTmpToken`                | OTP만 검증 (임시 토큰 없음)        |
| `twoFAManager.init2FA()`                       | QR 코드, 시크릿, 임시 토큰 생성 |
| `twoFAManager.cleanExpired2FA()`               | 만료된 임시 토큰 삭제               |
| `loginManager.login()`                         | 로그인 후 액세스 토큰 발급                |
| `user2FARepository`                            | 2FA 관련 DB 작업 접근            |

---

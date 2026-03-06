
# 🧾 User Duplication Check API

[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# 🧾 ユーザー重複チェック API

このドキュメントは、サインアップ時にユーザー関連の重複をチェックするためのAPIエンドポイント、特にメールとユーザー名を定義しています。両方のエンドポイントはPOSTメソッドを使用し、検証ロジックとレート制限が適用された標準化されたJSON応答を返します。

---

## 📌 `/check-email` \[POST]

**メールアドレスが既に登録されているかをチェックするエンドポイント。**

---

### ✅ リクエスト

* **Content-Type**: `application/json`
* **メソッド**: `POST`
* **ボディスキーマ**:

| フィールド | 型   | 必須 | 説明             |
| ------- | ------ | -------- | ----------------------- |
| `email` | string | ✅        | 確認するメールアドレス |

> メール形式を検証し、ユーザーリポジトリで重複をチェックします。

---

### 🔸 例 (JavaScript - `fetch`)

```js
const res = await fetch('/check-email', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({ email: 'test@example.com' })
});
const data = await res.json();
```

---

### ✅ レスポンス

#### ▶ 有効で利用可能なメール (HTTP 200)

```json
{
  "success": true,
  "msg": "Email is available."
}
```

#### ▶ 無効なメール形式 (HTTP 200)

```json
{
  "success": false,
  "msg": "Invalid email format."
}
```

#### ▶ 重複メール (HTTP 200)

```json
{
  "success": false,
  "msg": "Email already exists."
}
```

#### ▶ サーバーエラー (HTTP 500)

```json
{
  "msg": "An internal server error occurred during email duplication check."
}
```

---

### 🧩 追加の注記

* **レート制限**: クライアントあたり1分間に最大5リクエスト。
* **検証**: バックエンド `isValidEmail(email)` 関数を使用します。
* **スキーマ**: `{ email: string }`
* **エラー処理**: メール重複チェック用のカスタムエラーハンドラーが実装されています。

---

## 📌 `/check-name` \[POST]

**ユーザー名が既に登録されているかをチェックするエンドポイント。**

---

### ✅ リクエスト

* **Content-Type**: `application/json`
* **メソッド**: `POST`
* **ボディスキーマ**:

| フィールド | 型   | 必須 | 説明         |
| ------ | ------ | -------- | ------------------- |
| `name` | string | ✅        | 確認するユーザー名 |

> 名前形式を検証し、ユーザープロフィールリポジトリで重複をチェックします。

---

### 🔸 例 (JavaScript - `fetch`)

```js
const res = await fetch('/check-name', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({ name: 'john_doe' })
});
const data = await res.json();
```

---

### ✅ レスポンス

#### ▶ 有効で利用可能な名前 (HTTP 200)

```json
{
  "success": true,
  "msg": "Name is available."
}
```

#### ▶ 無効な名前形式 (HTTP 200)

```json
{
  "success": false,
  "msg": "Invalid name format."
}
```

#### ▶ 重複名 (HTTP 200)

```json
{
  "success": false,
  "msg": "Name already exists."
}
```

#### ▶ サーバーエラー (HTTP 500)

```json
{
  "msg": "An internal server error occurred during name duplication check."
}
```

---

### 🧩 追加の注記

* **レート制限**: クライアントあたり1分間に最大5リクエスト。
* **検証**: バックエンド `isValidName(name)` 関数を使用します。
* **スキーマ**: `{ name: string }`
* **エラー処理**: 名前重複チェック用のカスタムエラーハンドラーが実装されています。

---

## English

# 🧾 User Duplication Check API

This document defines the API endpoints for checking user-related duplicates during sign-up, specifically email and user name. Both endpoints use POST methods and return standardized JSON responses with validation logic and rate limiting applied.

---

## 📌 `/check-email` \[POST]

**Endpoint to check if an email address is already registered.**

---

### ✅ Request

* **Content-Type**: `application/json`
* **Method**: `POST`
* **Body Schema**:

| Field   | Type   | Required | Description             |
| ------- | ------ | -------- | ----------------------- |
| `email` | string | ✅        | Email address to verify |

> Validates email format and checks duplication in the user repository.

---

### 🔸 Example (JavaScript - `fetch`)

```js
const res = await fetch('/check-email', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({ email: 'test@example.com' })
});
const data = await res.json();
```

---

### ✅ Response

#### ▶ Valid and Available Email (HTTP 200)

```json
{
  "success": true,
  "msg": "Email is available."
}
```

#### ▶ Invalid Email Format (HTTP 200)

```json
{
  "success": false,
  "msg": "Invalid email format."
}
```

#### ▶ Duplicate Email (HTTP 200)

```json
{
  "success": false,
  "msg": "Email already exists."
}
```

#### ▶ Server Error (HTTP 500)

```json
{
  "msg": "An internal server error occurred during email duplication check."
}
```

---

### 🧩 Additional Notes

* **Rate Limiting**: Max 5 requests per minute per client.
* **Validation**: Uses backend `isValidEmail(email)` function.
* **Schema**: `{ email: string }`
* **Error Handling**: Custom error handler for email duplication check is implemented.

---

## 📌 `/check-name` \[POST]

**Endpoint to check if a user name is already registered.**

---

### ✅ Request

* **Content-Type**: `application/json`
* **Method**: `POST`
* **Body Schema**:

| Field  | Type   | Required | Description         |
| ------ | ------ | -------- | ------------------- |
| `name` | string | ✅        | User name to verify |

> Validates name format and checks duplication in the user profile repository.

---

### 🔸 Example (JavaScript - `fetch`)

```js
const res = await fetch('/check-name', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({ name: 'john_doe' })
});
const data = await res.json();
```

---

### ✅ Response

#### ▶ Valid and Available Name (HTTP 200)

```json
{
  "success": true,
  "msg": "Name is available."
}
```

#### ▶ Invalid Name Format (HTTP 200)

```json
{
  "success": false,
  "msg": "Invalid name format."
}
```

#### ▶ Duplicate Name (HTTP 200)

```json
{
  "success": false,
  "msg": "Name already exists."
}
```

#### ▶ Server Error (HTTP 500)

```json
{
  "msg": "An internal server error occurred during name duplication check."
}
```

---

### 🧩 Additional Notes

* **Rate Limiting**: Max 5 requests per minute per client.
* **Validation**: Uses backend `isValidName(name)` function.
* **Schema**: `{ name: string }`
* **Error Handling**: Custom error handler for name duplication check is implemented.

---

## 한글

# 🧾 사용자 중복 확인 API

이 문서는 가입 시 사용자 관련 중복을 확인하기 위한 API 엔드포인트, 특히 이메일과 사용자 이름을 정의합니다. 두 엔드포인트 모두 POST 메서드를 사용하며 검증 로직과 레이트 제한이 적용된 표준화된 JSON 응답을 반환합니다.

---

## 📌 `/check-email` \[POST]

**메일 주소가 이미 등록되어 있는지 확인하는 엔드포인트입니다.**

---

### ✅ 요청

* **Content-Type**: `application/json`
* **메서드**: `POST`
* **본문 스키마**:

| 필드   | 타입   | 필수 | 설명             |
| ------- | ------ | -------- | ----------------------- |
| `email` | string | ✅        | 확인할 이메일 주소 |

> 이메일 형식을 검증하고 사용자 저장소에서 중복을 확인합니다.

---

### 🔸 예제 (JavaScript - `fetch`)

```js
const res = await fetch('/check-email', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({ email: 'test@example.com' })
});
const data = await res.json();
```

---

### ✅ 응답

#### ▶ 유효하고 사용 가능한 이메일 (HTTP 200)

```json
{
  "success": true,
  "msg": "Email is available."
}
```

#### ▶ 잘못된 이메일 형식 (HTTP 200)

```json
{
  "success": false,
  "msg": "Invalid email format."
}
```

#### ▶ 중복 이메일 (HTTP 200)

```json
{
  "success": false,
  "msg": "Email already exists."
}
```

#### ▶ 서버 오류 (HTTP 500)

```json
{
  "msg": "An internal server error occurred during email duplication check."
}
```

---

### 🧩 추가 참고사항

* **레이트 제한**: 클라이언트당 분당 최대 5개 요청.
* **검증**: 백엔드 `isValidEmail(email)` 함수를 사용합니다.
* **스키마**: `{ email: string }`
* **오류 처리**: 이메일 중복 확인용 사용자 정의 오류 핸들러가 구현되어 있습니다.

---

## 📌 `/check-name` \[POST]

**사용자 이름이 이미 등록되어 있는지 확인하는 엔드포인트입니다.**

---

### ✅ 요청

* **Content-Type**: `application/json`
* **메서드**: `POST`
* **본문 스키마**:

| 필드  | 타입   | 필수 | 설명         |
| ------ | ------ | -------- | ------------------- |
| `name` | string | ✅        | 확인할 사용자 이름 |

> 이름 형식을 검증하고 사용자 프로필 저장소에서 중복을 확인합니다.

---

### 🔸 예제 (JavaScript - `fetch`)

```js
const res = await fetch('/check-name', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({ name: 'john_doe' })
});
const data = await res.json();
```

---

### ✅ 응답

#### ▶ 유효하고 사용 가능한 이름 (HTTP 200)

```json
{
  "success": true,
  "msg": "Name is available."
}
```

#### ▶ 잘못된 이름 형식 (HTTP 200)

```json
{
  "success": false,
  "msg": "Invalid name format."
}
```

#### ▶ 중복 이름 (HTTP 200)

```json
{
  "success": false,
  "msg": "Name already exists."
}
```

#### ▶ 서버 오류 (HTTP 500)

```json
{
  "msg": "An internal server error occurred during name duplication check."
}
```

---

### 🧩 추가 참고사항

* **레이트 제한**: 클라이언트당 분당 최대 5개 요청.
* **검증**: 백엔드 `isValidName(name)` 함수를 사용합니다.
* **스키마**: `{ name: string }`
* **오류 처리**: 이름 중복 확인용 사용자 정의 오류 핸들러가 구현되어 있습니다.

---

### 🔸 Example (JavaScript - `fetch`)

```js
const res = await fetch('/check-email', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({ email: 'test@example.com' })
});
const data = await res.json();
```

---

### ✅ Response

#### ▶ Valid and Available Email (HTTP 200)

```json
{
  "success": true,
  "msg": "Email is available."
}
```

#### ▶ Invalid Email Format (HTTP 200)

```json
{
  "success": false,
  "msg": "Invalid email format."
}
```

#### ▶ Duplicate Email (HTTP 200)

```json
{
  "success": false,
  "msg": "Email already exists."
}
```

#### ▶ Server Error (HTTP 500)

```json
{
  "msg": "An internal server error occurred during email duplication check."
}
```

---

### 🧩 Additional Notes

* **Rate Limiting**: Max 5 requests per minute per client.
* **Validation**: Uses backend `isValidEmail(email)` function.
* **Schema**: `{ email: string }`
* **Error Handling**: Custom error handler for email duplication check is implemented.

---

## 📌 `/check-name` \[POST]

**Endpoint to check if a user name is already registered.**

---

### ✅ Request

* **Content-Type**: `application/json`
* **Method**: `POST`
* **Body Schema**:

| Field  | Type   | Required | Description         |
| ------ | ------ | -------- | ------------------- |
| `name` | string | ✅        | User name to verify |

> Validates name format and checks duplication in the user profile repository.

---

### 🔸 Example (JavaScript - `fetch`)

```js
const res = await fetch('/check-name', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({ name: 'john_doe' })
});
const data = await res.json();
```

---

### ✅ Response

#### ▶ Valid and Available Name (HTTP 200)

```json
{
  "success": true,
  "msg": "Name is available."
}
```

#### ▶ Invalid Name Format (HTTP 200)

```json
{
  "success": false,
  "msg": "Invalid name format."
}
```

#### ▶ Duplicate Name (HTTP 200)

```json
{
  "success": false,
  "msg": "Name already exists."
}
```

#### ▶ Server Error (HTTP 500)

```json
{
  "msg": "An internal server error occurred during name duplication check."
}
```

---

### 🧩 Additional Notes

* **Rate Limiting**: Max 5 requests per minute per client.
* **Validation**: Uses backend `isValidName(name)` function.
* **Schema**: `{ name: string }`
* **Error Handling**: Custom error handler for name duplication check is implemented.

---

[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# 🧾 ユーザープロフィール API

**User Profile APIs**
ユーザープロフィール情報の取得・管理を行うエンドポイントです。ニックネーム変更、アバター画像の更新、アバター画像の取得を含みます。

---

## 📌 `/me` \[GET]

**🔍 認証済みユーザーのプロフィールとアクティビティ統計の取得**

---

### ✅ リクエスト

* **メソッド**: `GET`
* **URL**: `/api/users/me`
* **ヘッダー**:

  * `Authorization`: `Bearer <token>` ✅ *必須*

---

### ✅ レスポンス

#### ▶ 成功 (HTTP 200)

```json
{
  "success": true,
  "msg": "User Profile successfully retrieved.",
  "data": {
    {
    "success": true,
    "msg": "User Profile successfully retrieved.",
    "data": {
        "userInfo": {
            "email": "1@gmail.com",
            "name": "1",
            "avatar": "http://localhost:3000/public/1.png",
            "twoFA": false,
            "provider": "local"
        },
        "gameStats": {
            "totalGames": 2,
            "totalWins": 1,
            "winRate": 50
        },
        "oneOnOneHistory": [
            {
                "endedAt": "2025-07-01T03:00:56.890Z",
                "opponent": {
                    "id": 3,
                    "type": "user",
                    "name": "User 2"
                },
                "myScore": 1,
                "opponentScore": 2,
                "winnerId": 3
            },
            {
                "endedAt": "2025-07-01T03:00:56.890Z",
                "opponent": {
                    "id": 1,
                    "type": "ai",
                    "name": "AI"
                },
                "myScore": 0,
                "opponentScore": 3,
                "winnerId": 1
            }
        ],
        "tournHistory": [
            {
                "tournament_id": 1,
                "tournament_date": "2025-07-01 02:59:56",
                "participants": [
                    "User1",
                    "User2",
                    "User3",
                    "User4"
                ],
                "rounds": [
                    {
                        "endedAt": "2025-07-01T03:00:56.890Z",
                        "opponent": {
                            "id": 3,
                            "type": "user",
                            "name": "User2"
                        },
                        "myScore": 2,
                        "opponentScore": 1,
                        "winnerId": 2
                    },
                    {
                        "endedAt": "2025-07-01T03:00:56.890Z",
                        "opponent": {
                            "id": 5,
                            "type": "user",
                            "name": "User4"
                        },
                        "myScore": 2,
                        "opponentScore": 1,
                        "winnerId": 2
                    }
                ],
                "final_rank": 1
            }
          ]
       }
    }
  }
}
```

#### ▶ 未認証 (HTTP 401)

```json
{
  "msg": "Unauthorized"
}
```

#### ▶ Not Found (HTTP 404)

```json
{
  "msg": "User not found."
}
```

#### ▶ サーバーエラー (HTTP 500)

```json
{
  "msg": "An internal server error occurred while retrieving the user profile."
}
```

---

### 🧩 追加の注記

* **認証必須**: `preHandler: authenticate` を使用
* **アバター URL**: ユーザー ID で自動生成
* **2FA ステータス**: DB で有効な場合 `twoFA: true` を返す
* **統計/履歴**: (🚧 *Planned*) 現実装では準備済みだがコメントアウト
* **ログ**: サーバーエラーは Fastify logger で記録
* **スキーマ検証**: Fastify は TypeBox を使用

---

## 📌 `/me/name` \[PATCH]

**✏️ 認証済みユーザーの表示名 (ニックネーム) 更新**

---

### ✅ リクエスト

* **メソッド**: `PATCH`
* **Content-Type**: `application/json`
* **ヘッダー**:

  * `Authorization`: `Bearer <token>` (✅ 必須)
* **ボディ**:

| Field  | Type   | Required | Description             |
| ------ | ------ | -------- | ----------------------- |
| `name` | string | ✅        | New display name to set |

---

### 🔸 例 (JavaScript – `fetch`)

```js
const res = await fetch('/me/name', {
  method: 'PATCH',
  headers: {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer your_access_token'
  },
  body: JSON.stringify({ name: 'NewNickname' })
});
const data = await res.json();
```

---

### ✅ レスポンス

#### ▶ 成功 (HTTP 200)

```json
{
  "success": true,
  "msg": "Name has been updated."
}
```

#### ▶ 重複名 (HTTP 200)

```json
{
  "success": false,
  "msg": "This name is already registered"
}
```

#### ▶ サーバーエラー (HTTP 500)

```json
{
  "msg": "An internal server error occurred while processing the nickname update."
}
```

---

### 🧩 追加の注記

* **レート制限**: 1 分あたり 5 リクエスト
* **認証**: `authenticate` preHandler が必要
* **重複チェック**: `userProfilesRepository.checkDupRow("name", newName)`
* **更新ロジック**: `userProfilesRepository.updateRowByColumn()`
* **エラーログ**: Fastify logger を使用

---

## 📌 `/me/avatar` \[PUT]

**🖼️ 認証済みユーザーのアバター更新 (プロフィール画像)**

---

### ✅ リクエスト

* **メソッド**: `PUT`
* **Content-Type**: `multipart/form-data`
* **ヘッダー**:

  * `Authorization`: `Bearer <token>` (✅ 必須)
* **ボディ**:

  * `avatar`: 画像ファイル (png, jpeg など)

---

### 🔸 例 (JavaScript – `fetch` + FormData)

```js
const formData = new FormData();
formData.append('avatar', fileInput.files[0]);

const res = await fetch('/me/avatar', {
  method: 'PUT',
  headers: {
    'Authorization': 'Bearer your_access_token'
  },
  body: formData
});
const data = await res.json();
```

---

### ✅ レスポンス

#### ▶ 成功 (HTTP 200)

```json
{
  "success": true,
  "msg": "Avatar has been successfully updated."
}
```

#### ▶ 無効な形式 (HTTP 200)

```json
{
  "success": false,
  "msg": "Invalid avatar format."
}
```

#### ▶ サーバーエラー (HTTP 500)

```json
{
  "msg": "An internal server error occurred while updating the avatar."
}
```

---

### 🧩 追加の注記

* **レート制限**: 1 分あたり 5 リクエスト
* **認証**: `authenticate` preHandler が必要
* **検証**:

  * ファイルタイプとサイズをチェック
  * 画像形式のみ許可
* **保存**:

  * 既存アバターがある場合は削除
  * 設定されたアップロードディレクトリへ保存
* **エラーログ**: Fastify logger で内部ログを記録

---

## 📌 `/avatar` \[GET]

**🖼️ 認証済みユーザーのアバター画像取得**

---

### ✅ リクエスト

* **メソッド**: `GET`
* **ヘッダー**:

  * `Authorization`: `Bearer <token>` (✅ 必須)

---

### ✅ レスポンス

#### ▶ 成功 (HTTP 200)

* ユーザーのアバター画像をバイナリで返します (例: PNG, JPEG)
* `Content-Type` はファイル形式に一致します (`image/png`, `image/jpeg` など)

```
<binary image stream>
```

#### ▶ Not Found (HTTP 404)

```json
{
  "msg": "User not found."
}
```

```json
{
  "msg": "Avatar image not found."
}
```

#### ▶ サーバーエラー (HTTP 500)

```json
{
  "msg": "An internal server error occurred while retrieving the avatar."
}
```

---

### 🧩 追加の注記

* **認証**: `authenticate` preHandler が必要
* **デフォルト**: `avatar` が `null` の場合 `uploads/avatar.webp` を使用
* **検証**:

  * ファイルシステム上の存在を確認
* **ストリーミング**: `fs.createReadStream()` で配信
* **ログ**: 内部エラーを Fastify logger で記録

---

## English

# 🧾 User Profile API

**User Profile APIs**
Endpoints for retrieving and managing user profile information — change nickname, avatar image, and display avatar image.

---

## 📌 `/me` \[GET]

**🔍 Retrieve authenticated user’s profile and activity statistics**

---

### ✅ Request

* **Method**: `GET`
* **URL**: `/api/users/me`
* **Headers**:

  * `Authorization`: `Bearer <token>` ✅ *Required*

---

### ✅ Response

#### ▶ Success (HTTP 200)

```json
{
  "success": true,
  "msg": "User Profile successfully retrieved.",
  "data": {
    {
    "success": true,
    "msg": "User Profile successfully retrieved.",
    "data": {
        "userInfo": {
            "email": "1@gmail.com",
            "name": "1",
            "avatar": "http://localhost:3000/public/1.png",
            "twoFA": false,
            "provider": "local"
        },
        "gameStats": {
            "totalGames": 2,
            "totalWins": 1,
            "winRate": 50
        },
        "oneOnOneHistory": [
            {
                "endedAt": "2025-07-01T03:00:56.890Z",
                "opponent": {
                    "id": 3,
                    "type": "user",
                    "name": "User 2"
                },
                "myScore": 1,
                "opponentScore": 2,
                "winnerId": 3
            },
            {
                "endedAt": "2025-07-01T03:00:56.890Z",
                "opponent": {
                    "id": 1,
                    "type": "ai",
                    "name": "AI"
                },
                "myScore": 0,
                "opponentScore": 3,
                "winnerId": 1
            }
        ],
        "tournHistory": [
            {
                "tournament_id": 1,
                "tournament_date": "2025-07-01 02:59:56",
                "participants": [
                    "User1",
                    "User2",
                    "User3",
                    "User4"
                ],
                "rounds": [
                    {
                        "endedAt": "2025-07-01T03:00:56.890Z",
                        "opponent": {
                            "id": 3,
                            "type": "user",
                            "name": "User2"
                        },
                        "myScore": 2,
                        "opponentScore": 1,
                        "winnerId": 2
                    },
                    {
                        "endedAt": "2025-07-01T03:00:56.890Z",
                        "opponent": {
                            "id": 5,
                            "type": "user",
                            "name": "User4"
                        },
                        "myScore": 2,
                        "opponentScore": 1,
                        "winnerId": 2
                    }
                ],
                "final_rank": 1
            }
          ]
       }
    }
  }
}
```

#### ▶ Unauthorized (HTTP 401)

```json
{
  "msg": "Unauthorized"
}
```

#### ▶ Not Found (HTTP 404)

```json
{
  "msg": "User not found."
}
```

#### ▶ Server Error (HTTP 500)

```json
{
  "msg": "An internal server error occurred while retrieving the user profile."
}
```

---

### 🧩 Additional Notes

* **Authentication Required**: Uses `preHandler: authenticate`
* **Avatar URL**: Automatically generated using user ID
* **2FA Status**: Returns `twoFA: true` if enabled in DB
* **Stats / Match History**: (🚧 *Planned*) Data like games, wins, 1v1 and tournament history is prepared but commented in current implementation
* **Logging**: All server errors are logged via Fastify logger
* **Schema Validation**: Fastify uses TypeBox for schema enforcement

---

## 📌 `/me/name` \[PATCH]

**✏️ Update authenticated user’s display name (nickname)**

---

### ✅ Request

* **Method**: `PATCH`
* **Content-Type**: `application/json`
* **Headers**:

  * `Authorization`: `Bearer <token>` (✅ required)
* **Body**:

| Field  | Type   | Required | Description             |
| ------ | ------ | -------- | ----------------------- |
| `name` | string | ✅        | New display name to set |

---

### 🔸 Example (JavaScript – `fetch`)

```js
const res = await fetch('/me/name', {
  method: 'PATCH',
  headers: {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer your_access_token'
  },
  body: JSON.stringify({ name: 'NewNickname' })
});
const data = await res.json();
```

---

### ✅ Response

#### ▶ Success (HTTP 200)

```json
{
  "success": true,
  "msg": "Name has been updated."
}
```

#### ▶ Duplicate Name (HTTP 200)

```json
{
  "success": false,
  "msg": "This name is already registered"
}
```

#### ▶ Server Error (HTTP 500)

```json
{
  "msg": "An internal server error occurred while processing the nickname update."
}
```

---

### 🧩 Additional Notes

* **Rate Limiting**: Max 5 requests per minute
* **Authentication**: Required via `authenticate` preHandler
* **Duplicate Check**: `userProfilesRepository.checkDupRow("name", newName)`
* **Update Logic**: Updates via `userProfilesRepository.updateRowByColumn()`
* **Error Logging**: Uses Fastify’s built-in logger

---

## 📌 `/me/avatar` \[PUT]

**🖼️ Update authenticated user’s avatar (profile image)**

---

### ✅ Request

* **Method**: `PUT`
* **Content-Type**: `multipart/form-data`
* **Headers**:

  * `Authorization`: `Bearer <token>` (✅ required)
* **Body**:

  * `avatar`: image file (png, jpeg, etc.)

---

### 🔸 Example (JavaScript – `fetch` + FormData)

```js
const formData = new FormData();
formData.append('avatar', fileInput.files[0]);

const res = await fetch('/me/avatar', {
  method: 'PUT',
  headers: {
    'Authorization': 'Bearer your_access_token'
  },
  body: formData
});
const data = await res.json();
```

---

### ✅ Response

#### ▶ Success (HTTP 200)

```json
{
  "success": true,
  "msg": "Avatar has been successfully updated."
}
```

#### ▶ Invalid Format (HTTP 200)

```json
{
  "success": false,
  "msg": "Invalid avatar format."
}
```

#### ▶ Server Error (HTTP 500)

```json
{
  "msg": "An internal server error occurred while updating the avatar."
}
```

---

### 🧩 Additional Notes

* **Rate Limiting**: Max 5 requests per minute
* **Authentication**: Required via `authenticate` preHandler
* **Validation**:

  * File type and size checked
  * Only image formats allowed
* **Storage**:

  * Deletes existing avatar if present
  * Saves to configured upload directory
* **Error Logging**: Fastify logger handles internal logs

---

## 📌 `/avatar` \[GET]

**🖼️ Retrieve avatar image of the authenticated user**

---

### ✅ Request

* **Method**: `GET`
* **Headers**:

  * `Authorization`: `Bearer <token>` (✅ required)

---

### ✅ Response

#### ▶ Success (HTTP 200)

* Returns the user's avatar image as binary (e.g., PNG, JPEG)
* `Content-Type` will match the file type (`image/png`, `image/jpeg`, etc.)

```
<binary image stream>
```

#### ▶ Not Found (HTTP 404)

```json
{
  "msg": "User not found."
}
```

```json
{
  "msg": "Avatar image not found."
}
```

#### ▶ Server Error (HTTP 500)

```json
{
  "msg": "An internal server error occurred while retrieving the avatar."
}
```

---

### 🧩 Additional Notes

* **Authentication**: Required via `authenticate` preHandler
* **Default Fallback**: If `avatar` field is `null`, defaults to `uploads/avatar.webp`
* **Validation**:

  * Checks whether the file exists on the file system
* **Streaming**: Uses `fs.createReadStream()` to stream the file
* **Logging**: Internal errors are logged via Fastify’s logger

---

## 한글

# 🧾 User Profile API

**User Profile APIs**
사용자 프로필 정보를 조회하고 관리하는 엔드포인트입니다. 닉네임 변경, 아바타 이미지 변경, 아바타 이미지 표시를 포함합니다.

---

## 📌 `/me` \[GET]

**🔍 인증된 사용자의 프로필 및 활동 통계 조회**

---

### ✅ 요청

* **Method**: `GET`
* **URL**: `/api/users/me`
* **Headers**:

  * `Authorization`: `Bearer <token>` ✅ *필수*

---

### ✅ 응답

#### ▶ 성공 (HTTP 200)

```json
{
  "success": true,
  "msg": "User Profile successfully retrieved.",
  "data": {
    {
    "success": true,
    "msg": "User Profile successfully retrieved.",
    "data": {
        "userInfo": {
            "email": "1@gmail.com",
            "name": "1",
            "avatar": "http://localhost:3000/public/1.png",
            "twoFA": false,
            "provider": "local"
        },
        "gameStats": {
            "totalGames": 2,
            "totalWins": 1,
            "winRate": 50
        },
        "oneOnOneHistory": [
            {
                "endedAt": "2025-07-01T03:00:56.890Z",
                "opponent": {
                    "id": 3,
                    "type": "user",
                    "name": "User 2"
                },
                "myScore": 1,
                "opponentScore": 2,
                "winnerId": 3
            },
            {
                "endedAt": "2025-07-01T03:00:56.890Z",
                "opponent": {
                    "id": 1,
                    "type": "ai",
                    "name": "AI"
                },
                "myScore": 0,
                "opponentScore": 3,
                "winnerId": 1
            }
        ],
        "tournHistory": [
            {
                "tournament_id": 1,
                "tournament_date": "2025-07-01 02:59:56",
                "participants": [
                    "User1",
                    "User2",
                    "User3",
                    "User4"
                ],
                "rounds": [
                    {
                        "endedAt": "2025-07-01T03:00:56.890Z",
                        "opponent": {
                            "id": 3,
                            "type": "user",
                            "name": "User2"
                        },
                        "myScore": 2,
                        "opponentScore": 1,
                        "winnerId": 2
                    },
                    {
                        "endedAt": "2025-07-01T03:00:56.890Z",
                        "opponent": {
                            "id": 5,
                            "type": "user",
                            "name": "User4"
                        },
                        "myScore": 2,
                        "opponentScore": 1,
                        "winnerId": 2
                    }
                ],
                "final_rank": 1
            }
          ]
       }
    }
  }
}
```

#### ▶ 미인증 (HTTP 401)

```json
{
  "msg": "Unauthorized"
}
```

#### ▶ Not Found (HTTP 404)

```json
{
  "msg": "User not found."
}
```

#### ▶ 서버 오류 (HTTP 500)

```json
{
  "msg": "An internal server error occurred while retrieving the user profile."
}
```

---

### 🧩 추가 참고사항

* **인증 필요**: `preHandler: authenticate` 사용
* **아바타 URL**: 사용자 ID로 자동 생성
* **2FA 상태**: DB에서 활성화된 경우 `twoFA: true` 반환
* **통계/히스토리**: (🚧 *Planned*) 현 구현은 준비되어 있으나 주석 처리됨
* **로깅**: 모든 서버 에러는 Fastify logger로 기록
* **스키마 검증**: Fastify는 TypeBox 사용

---

## 📌 `/me/name` \[PATCH]

**✏️ 인증된 사용자의 표시 이름(닉네임) 변경**

---

### ✅ 요청

* **Method**: `PATCH`
* **Content-Type**: `application/json`
* **Headers**:

  * `Authorization`: `Bearer <token>` (✅ 필수)
* **Body**:

| Field  | Type   | Required | Description             |
| ------ | ------ | -------- | ----------------------- |
| `name` | string | ✅        | New display name to set |

---

### 🔸 예제 (JavaScript – `fetch`)

```js
const res = await fetch('/me/name', {
  method: 'PATCH',
  headers: {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer your_access_token'
  },
  body: JSON.stringify({ name: 'NewNickname' })
});
const data = await res.json();
```

---

### ✅ 응답

#### ▶ 성공 (HTTP 200)

```json
{
  "success": true,
  "msg": "Name has been updated."
}
```

#### ▶ 중복 이름 (HTTP 200)

```json
{
  "success": false,
  "msg": "This name is already registered"
}
```

#### ▶ 서버 오류 (HTTP 500)

```json
{
  "msg": "An internal server error occurred while processing the nickname update."
}
```

---

### 🧩 추가 참고사항

* **레이트 제한**: 분당 최대 5회
* **인증**: `authenticate` preHandler 필요
* **중복 체크**: `userProfilesRepository.checkDupRow("name", newName)`
* **업데이트 로직**: `userProfilesRepository.updateRowByColumn()`
* **에러 로깅**: Fastify 내장 logger 사용

---

## 📌 `/me/avatar` \[PUT]

**🖼️ 인증된 사용자의 아바타(프로필 이미지) 업데이트**

---

### ✅ 요청

* **Method**: `PUT`
* **Content-Type**: `multipart/form-data`
* **Headers**:

  * `Authorization`: `Bearer <token>` (✅ 필수)
* **Body**:

  * `avatar`: 이미지 파일 (png, jpeg 등)

---

### 🔸 예제 (JavaScript – `fetch` + FormData)

```js
const formData = new FormData();
formData.append('avatar', fileInput.files[0]);

const res = await fetch('/me/avatar', {
  method: 'PUT',
  headers: {
    'Authorization': 'Bearer your_access_token'
  },
  body: formData
});
const data = await res.json();
```

---

### ✅ 응답

#### ▶ 성공 (HTTP 200)

```json
{
  "success": true,
  "msg": "Avatar has been successfully updated."
}
```

#### ▶ 잘못된 형식 (HTTP 200)

```json
{
  "success": false,
  "msg": "Invalid avatar format."
}
```

#### ▶ 서버 오류 (HTTP 500)

```json
{
  "msg": "An internal server error occurred while updating the avatar."
}
```

---

### 🧩 추가 참고사항

* **레이트 제한**: 분당 최대 5회
* **인증**: `authenticate` preHandler 필요
* **검증**:

  * 파일 타입 및 크기 확인
  * 이미지 형식만 허용
* **저장**:

  * 기존 아바타가 있으면 삭제
  * 설정된 업로드 디렉토리에 저장
* **에러 로깅**: Fastify logger 사용

---

## 📌 `/avatar` \[GET]

**🖼️ 인증된 사용자의 아바타 이미지 조회**

---

### ✅ 요청

* **Method**: `GET`
* **Headers**:

  * `Authorization`: `Bearer <token>` (✅ 필수)

---

### ✅ 응답

#### ▶ 성공 (HTTP 200)

* 사용자의 아바타 이미지를 바이너리로 반환 (예: PNG, JPEG)
* `Content-Type` 은 파일 형식에 맞게 설정 (`image/png`, `image/jpeg` 등)

```
<binary image stream>
```

#### ▶ Not Found (HTTP 404)

```json
{
  "msg": "User not found."
}
```

```json
{
  "msg": "Avatar image not found."
}
```

#### ▶ 서버 오류 (HTTP 500)

```json
{
  "msg": "An internal server error occurred while retrieving the avatar."
}
```

---

### 🧩 추가 참고사항

* **인증**: `authenticate` preHandler 필요
* **기본값**: `avatar` 가 `null` 이면 `uploads/avatar.webp` 사용
* **검증**:

  * 파일 시스템에서 파일 존재 여부 확인
* **스트리밍**: `fs.createReadStream()` 으로 스트림 전송
* **로깅**: 내부 에러는 Fastify logger로 기록

---

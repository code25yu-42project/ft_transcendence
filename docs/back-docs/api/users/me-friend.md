[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# 👤 ユーザーフレンド API サマリー (Fastify プラグイン)

このプラグインは、以下の友達管理機能を提供します:

* フレンドリスト取得
* ユーザーのフォロー (友達追加)
* フレンドのプロフィール取得
* ユーザーのアンフォロー (友達削除)

---

## 📌 `GET /api/users/me/friends`

**説明**:
認証済みユーザーのフレンドリストとプロフィールを取得します。

### ✅ リクエスト

* **認証必須** (`Bearer` トークン)

### ✅ レスポンス

* **200 OK**

```json
{
  "success": true,
  "msg": "Friend list successfully retrieved.",
  "data": 
  {
  {
      "success": true,
      "msg": "Friend Profile successfully retrieved.",
      "data": {
          "friendInfo": {
              "name": "1",
              "avatar": "http://localhost:3000/public/1.png"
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
  },
  }
}
```

* **401 Unauthorized**

```json
{
  "msg": "Unauthorized"
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred while retrieving friend list."
}
```

---

## 📌 `POST /api/users/me/friends`

**説明**:
表示名で他のユーザーをフォローします。

### ✅ リクエスト

```json
{
  "friend_name": "FriendName"
}
```

* **認証必須**

### ✅ レスポンス

* **200 OK**

```json
{
  "success": true,
  "msg": "Successfully followed the user."
}
```

* **401 Unauthorized**

```json
{
  "msg": "Unauthorized"
}
```

* **409 Conflict**

```json
{
  "msg": "User does not exist."
}
```

or

```json
{
  "msg": "You are already following this user."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred while following the user."
}
```

---

## 📌 `GET /api/users/me/friends/:id`

**説明**:
ユーザー ID でフレンドのプロフィールと統計を取得します。

### ✅ リクエスト

* **認証必須**
* URL パラメータ: `id` (フレンドのユーザー ID)

### ✅ レスポンス

* **200 OK**

```json
{
  "success": true,
  "msg": "Friend Profile successfully retrieved.",
  "data": {
    "userInfo": {
      "name": "username",
      "avatar": "http://localhost:3000/public/2345260e-635c-47e5-9648-2597fb864860.png",
    }
  }
}
```

* **401 Unauthorized**

```json
{
  "msg": "Unauthorized"
}
```

* **404 Not Found**

```json
{
  "msg": "User not found."
}
```

* **409 Conflict**

```json
{
  "msg": "Invalid friend ID."
}
```

or

```json
{
  "msg": "You are not following this user."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred while retrieving the user profile."
}
```

---

## 📌 `DELETE /api/users/me/friends/:id`

**説明**:
ユーザー ID でフレンドをアンフォロー (削除) します。

### ✅ リクエスト

* **認証必須**
* URL パラメータ: `id` (フレンドのユーザー ID)

### ✅ レスポンス

* **200 OK**

```json
{
  "success": true,
  "msg": "Successfully unfollowed the user."
}
```

* **401 Unauthorized**

```json
{
  "msg": "Unauthorized"
}
```

* **409 Conflict**

```json
{
  "msg": "Invalid friend ID."
}
```

or

```json
{
  "msg": "You are not following this user."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred while unfollowing the user."
}
```

---

## 🔧 内部コンポーネント サマリー

| Component                | 目的                                                 |
| ------------------------ | ------------------------------------------------------- |
| `userProfilesRepository` | ユーザープロフィールと統計を取得                  |
| `friendsRepository`      | 友達関係の管理 (フォロー/アンフォロー、照会) |
| `authenticate`           | ユーザー認証を検証するミドルウェア                |

---

## English

# 👤 User Friends API Summary (Fastify Plugin)

This plugin provides user friend management functionality, including:

* Retrieving friend list
* Following a user (adding a friend)
* Getting a friend's profile
* Unfollowing a user (removing a friend)

---

## 📌 `GET /api/users/me/friends`

**Description**:
Retrieves the authenticated user's friend list with their profiles.

### ✅ Request

* **Authentication required** (`Bearer` token)

### ✅ Response

* **200 OK**

```json
{
  "success": true,
  "msg": "Friend list successfully retrieved.",
  "data": 
  {
  {
      "success": true,
      "msg": "Friend Profile successfully retrieved.",
      "data": {
          "friendInfo": {
              "name": "1",
              "avatar": "http://localhost:3000/public/1.png"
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
  },
  }
}
```

* **401 Unauthorized**

```json
{
  "msg": "Unauthorized"
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred while retrieving friend list."
}
```

---

## 📌 `POST /api/users/me/friends`

**Description**:
Follow another user by their display name.

### ✅ Request

```json
{
  "friend_name": "FriendName"
}
```

* **Authentication required**

### ✅ Response

* **200 OK**

```json
{
  "success": true,
  "msg": "Successfully followed the user."
}
```

* **401 Unauthorized**

```json
{
  "msg": "Unauthorized"
}
```

* **409 Conflict**

```json
{
  "msg": "User does not exist."
}
```

or

```json
{
  "msg": "You are already following this user."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred while following the user."
}
```

---

## 📌 `GET /api/users/me/friends/:id`

**Description**:
Retrieve profile and stats of a friend by their user ID.

### ✅ Request

* **Authentication required**
* URL parameter: `id` (friend's user ID)

### ✅ Response

* **200 OK**

```json
{
  "success": true,
  "msg": "Friend Profile successfully retrieved.",
  "data": {
    "userInfo": {
      "name": "username",
      "avatar": "http://localhost:3000/public/2345260e-635c-47e5-9648-2597fb864860.png",
    }
  }
}
```

* **401 Unauthorized**

```json
{
  "msg": "Unauthorized"
}
```

* **404 Not Found**

```json
{
  "msg": "User not found."
}
```

* **409 Conflict**

```json
{
  "msg": "Invalid friend ID."
}
```

or

```json
{
  "msg": "You are not following this user."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred while retrieving the user profile."
}
```

---

## 📌 `DELETE /api/users/me/friends/:id`

**Description**:
Unfollow (remove) a friend by their user ID.

### ✅ Request

* **Authentication required**
* URL parameter: `id` (friend's user ID)

### ✅ Response

* **200 OK**

```json
{
  "success": true,
  "msg": "Successfully unfollowed the user."
}
```

* **401 Unauthorized**

```json
{
  "msg": "Unauthorized"
}
```

* **409 Conflict**

```json
{
  "msg": "Invalid friend ID."
}
```

or

```json
{
  "msg": "You are not following this user."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred while unfollowing the user."
}
```

---

## 🔧 Internal Components Summary

| Component                | Purpose                                                 |
| ------------------------ | ------------------------------------------------------- |
| `userProfilesRepository` | Retrieves user profiles and statistics                  |
| `friendsRepository`      | Manages friend relationships (follow/unfollow, queries) |
| `authenticate`           | Middleware to verify user authentication                |

---

## 한글

# 👤 User Friends API 요약 (Fastify 플러그인)

이 플러그인은 다음 친구 관리 기능을 제공합니다:

* 친구 목록 조회
* 사용자 팔로우 (친구 추가)
* 친구 프로필 조회
* 사용자 언팔로우 (친구 삭제)

---

## 📌 `GET /api/users/me/friends`

**설명**:
인증된 사용자의 친구 목록과 프로필을 조회합니다.

### ✅ 요청

* **인증 필요** (`Bearer` 토큰)

### ✅ 응답

* **200 OK**

```json
{
  "success": true,
  "msg": "Friend list successfully retrieved.",
  "data": 
  {
  {
      "success": true,
      "msg": "Friend Profile successfully retrieved.",
      "data": {
          "friendInfo": {
              "name": "1",
              "avatar": "http://localhost:3000/public/1.png"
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
  },
  }
}
```

* **401 Unauthorized**

```json
{
  "msg": "Unauthorized"
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred while retrieving friend list."
}
```

---

## 📌 `POST /api/users/me/friends`

**설명**:
표시 이름으로 다른 사용자를 팔로우합니다.

### ✅ 요청

```json
{
  "friend_name": "FriendName"
}
```

* **인증 필요**

### ✅ 응답

* **200 OK**

```json
{
  "success": true,
  "msg": "Successfully followed the user."
}
```

* **401 Unauthorized**

```json
{
  "msg": "Unauthorized"
}
```

* **409 Conflict**

```json
{
  "msg": "User does not exist."
}
```

or

```json
{
  "msg": "You are already following this user."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred while following the user."
}
```

---

## 📌 `GET /api/users/me/friends/:id`

**설명**:
사용자 ID로 친구의 프로필과 통계를 조회합니다.

### ✅ 요청

* **인증 필요**
* URL 파라미터: `id` (친구의 사용자 ID)

### ✅ 응답

* **200 OK**

```json
{
  "success": true,
  "msg": "Friend Profile successfully retrieved.",
  "data": {
    "userInfo": {
      "name": "username",
      "avatar": "http://localhost:3000/public/2345260e-635c-47e5-9648-2597fb864860.png",
    }
  }
}
```

* **401 Unauthorized**

```json
{
  "msg": "Unauthorized"
}
```

* **404 Not Found**

```json
{
  "msg": "User not found."
}
```

* **409 Conflict**

```json
{
  "msg": "Invalid friend ID."
}
```

or

```json
{
  "msg": "You are not following this user."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred while retrieving the user profile."
}
```

---

## 📌 `DELETE /api/users/me/friends/:id`

**설명**:
사용자 ID로 친구를 언팔로우 (삭제)합니다.

### ✅ 요청

* **인증 필요**
* URL 파라미터: `id` (친구의 사용자 ID)

### ✅ 응답

* **200 OK**

```json
{
  "success": true,
  "msg": "Successfully unfollowed the user."
}
```

* **401 Unauthorized**

```json
{
  "msg": "Unauthorized"
}
```

* **409 Conflict**

```json
{
  "msg": "Invalid friend ID."
}
```

or

```json
{
  "msg": "You are not following this user."
}
```

* **500 Internal Server Error**

```json
{
  "msg": "An internal server error occurred while unfollowing the user."
}
```

---

## 🔧 내부 컴포넌트 요약

| Component                | 목적                                                 |
| ------------------------ | ------------------------------------------------------- |
| `userProfilesRepository` | 사용자 프로필 및 통계 조회                  |
| `friendsRepository`      | 친구 관계 관리 (팔로우/언팔로우, 조회) |
| `authenticate`           | 사용자 인증을 검증하는 미들웨어                |

---

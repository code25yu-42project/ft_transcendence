[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# ゲーム読み取りクエリと結果

## 🔎 プレイヤークエリ
### 📌 getPlayerById(playerId: number)
: プレイヤーIDでプレイヤー情報を取得します。
```json
{
  "id": 1,
  "type": "user",
  "user_id": 101,
  "display_name": "Player1",
  "created_at": "2025-06-30T12:00:00Z"
}
```

### 📌 getPlayerByUserId(userId: number)
: ユーザーIDでプレイヤー情報を取得します。
```json
{
  "id": 1,
  "type": "user",
  "user_id": 101,
  "display_name": "Player1",
  "created_at": "2025-06-30T12:00:00Z"
}
```
---
## 🔎 ゲーム情報クエリ
### 📌 getGameById(gameId: number)
: ゲームIDでゲーム情報を取得します。
```json
{
  "id": 10,
  "type": "local_1v1",
  "status": "finished",
  "winner_id": 1,
  "started_at": "2025-06-30T10:00:00Z",
  "ended_at": "2025-06-30T10:30:00Z"
}
```

### 📌 getGameParticipants(gameId: number)
: 指定ゲームIDの参加者情報を取得します。
```json
[
  {
    "id": 1,
    "type": "user",
    "user_id": 101,
    "display_name": "Player1",
    "score": 11
  },
  {
    "id": 2,
    "type": "ai",
    "user_id": null,
    "display_name": "AI_Player",
    "score": 7
  }
]
```
---
## 🔎 1v1 ゲーム履歴クエリ
### 📌 getUser1v1History(userId: number)
: 特定ユーザーIDの 1v1 履歴を取得します。完了した試合のみが返り、相手情報とスコアが含まれます。
```json
[
  {
    "endedAt": "2025-06-30T10:30:00Z",
    "opponent": {
      "id": 2,
      "type": "ai",
      "user_id": null,
      "display_name": "AI_Player"
    },
    "myScore": 11,
    "opponentScore": 7,
    "winnerId": 1
  }
]
```
---

## English

# Game Read Queries and Results

## 🔎 Player Query
### 📌 getPlayerById(playerId: number)
: Retrieves player information by player ID.
```json
{
  "id": 1,
  "type": "user",
  "user_id": 101,
  "display_name": "Player1",
  "created_at": "2025-06-30T12:00:00Z"
}
```

### 📌 getPlayerByUserId(userId: number)
: Retrieves player information by user ID.
```json
{
  "id": 1,
  "type": "user",
  "user_id": 101,
  "display_name": "Player1",
  "created_at": "2025-06-30T12:00:00Z"
}
```
---
## 🔎 Game Information Query
### 📌 getGameById(gameId: number)
: Retrieves game information by game ID.
```json
{
  "id": 10,
  "type": "local_1v1",
  "status": "finished",
  "winner_id": 1,
  "started_at": "2025-06-30T10:00:00Z",
  "ended_at": "2025-06-30T10:30:00Z"
}
```

### 📌 getGameParticipants(gameId: number)
: Retrieves participant information for a specific game ID.
```json
[
  {
    "id": 1,
    "type": "user",
    "user_id": 101,
    "display_name": "Player1",
    "score": 11
  },
  {
    "id": 2,
    "type": "ai",
    "user_id": null,
    "display_name": "AI_Player",
    "score": 7
  }
]
```
---
## 🔎 1v1 Game History Query
### 📌 getUser1v1History(userId: number)
: Retrieves 1v1 game history for a specific user ID. Only completed games are returned, including opponent information and scores.
```json
[
  {
    "endedAt": "2025-06-30T10:30:00Z",
    "opponent": {
      "id": 2,
      "type": "ai",
      "user_id": null,
      "display_name": "AI_Player"
    },
    "myScore": 11,
    "opponentScore": 7,
    "winnerId": 1
  }
]
```
---

## 한글

# 게임 조회 쿼리 및 결과

## 🔎 플레이어 조회
### 📌 getPlayerById(playerId: number)
: 플레이어 ID로 플레이어 정보를 조회합니다.
```json
{
  "id": 1,
  "type": "user",
  "user_id": 101,
  "display_name": "Player1",
  "created_at": "2025-06-30T12:00:00Z"
}
```

### 📌 getPlayerByUserId(userId: number)
: 사용자 ID로 플레이어 정보를 조회합니다.
```json
{
  "id": 1,
  "type": "user",
  "user_id": 101,
  "display_name": "Player1",
  "created_at": "2025-06-30T12:00:00Z"
}
```
---
## 🔎 게임 정보 조회
### 📌 getGameById(gameId: number)
: 게임 ID로 게임 정보를 조회합니다.
```json
{
  "id": 10,
  "type": "local_1v1",
  "status": "finished",
  "winner_id": 1,
  "started_at": "2025-06-30T10:00:00Z",
  "ended_at": "2025-06-30T10:30:00Z"
}
```

### 📌 getGameParticipants(gameId: number)
: 특정 게임 ID의 참가자 정보를 조회합니다.
```json
[
  {
    "id": 1,
    "type": "user",
    "user_id": 101,
    "display_name": "Player1",
    "score": 11
  },
  {
    "id": 2,
    "type": "ai",
    "user_id": null,
    "display_name": "AI_Player",
    "score": 7
  }
]
```
---
## 🔎 1v1 게임 기록 조회
### 📌 getUser1v1History(userId: number)
: 특정 사용자 ID의 1v1 기록을 조회합니다. 완료된 경기만 반환되며 상대 정보와 점수를 포함합니다.
```json
[
  {
    "endedAt": "2025-06-30T10:30:00Z",
    "opponent": {
      "id": 2,
      "type": "ai",
      "user_id": null,
      "display_name": "AI_Player"
    },
    "myScore": 11,
    "opponentScore": 7,
    "winnerId": 1
  }
]
```
---

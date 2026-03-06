[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# Games API 仕様

このドキュメントはゲームセッション管理エンドポイントを説明します。

---
## **POST `/api/games`**

**説明**

新しいゲームセッションを作成します。

### **リクエスト**

- **Method**: `POST`
- **Path**: `/api/games`
- **Content-Type**: `application/json`
- **Body Schema**: `CreateGameRequestDtoSchema`
    - ゲーム作成に必要なパラメータ (モード、プレイヤー情報など)

### **期待されるフォームフィールド**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | Game mode (`local_1v1`, `ai_1v1`, `tournament`) |
| `players` | array | ✅ | プレイヤー配列 |

### **Player Object**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | プレイヤー種別 (`user`, `guest`, `ai`) |
| `userId` | number | Optional | ユーザーID (`user` の場合必須) |
| `displayName` | string | Optional | 表示名 (`guest` の場合必須) |

### **レスポンス**

- **201 Created**
    
    ```json
    {
      "gameId": "string",
      "status": "waiting",
      "type": "string",
      "players": [
        {
          "id": "number",
          "type": "string",
          "name": "string"
        }
      ]
    }
    ```
    
    作成されたゲーム詳細を返します。
    
- **400 Bad Request**
    
    ```json
    {
      "message": "Invalid input data: <error details>"
    }
    ```
    
    バリデーションエラー。
    
- **500 Internal Server Error**
    
    ```json
    {
      "message": "Internal server error"
    }
    ```
    

### **注記**

- ゲームモードに応じてプレイヤー数を検証します。
- `gameRepository` を `GameManager` に注入します。
- 認証は計画中で、現在はテストのため無効化。
---

## **GET `/api/games/:gameId`**

**説明**

ゲームセッションの現在状態を取得します。

### **リクエスト**

- **Method**: `GET`
- **Path**: `/api/games/:gameId`
- **Path Parameters**:
    - `gameId` (string) – 対象ゲームID。

### **レスポンス**

- **200 OK**
    
    ```json
    {
      "gameId": "string",
      "status": "string",
      "type": "string",
      "players": [
        {
          "id": "number",
          "type": "string",
          "name": "string"
        }
      ]
    }
    ```
    
    セッション詳細を返します。
    
- **404 Not Found**
    
    ```json
    {
      "message": "Game not found"
    }
    ```
    
- **500 Internal Server Error**
    
    ```json
    {
      "message": "Internal server error"
    }
    ```
    

### **注記**

- `GameManager` にアクティブセッションがなければ DB を参照します。
- 認証は計画中で現在無効化。

---

## **POST `/api/games/:gameId/cancel`**

**説明**

既存のゲームセッションをキャンセルします。

### **リクエスト**

- **Method**: `POST`
- **Path**: `/api/games/:gameId/cancel`
- **Content-Type**: `application/json`
- **Path Parameters**:
    - `gameId` (string) – 対象ゲームID。

### **期待されるフォームフィールド**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `gameId` | string | ✅ | ゲームID |
| `reason` | string | Optional | キャンセル理由 (`user_exit`, `page_unload`, `network_error`, `manual_cancel`) |
- **Body Schema**:
    
    ```
    {
      reason?: 'user_exit' | 'page_unload' | 'network_error' | 'manual_cancel'
    }
    ```
    

### **レスポンス**

- **200 OK**
    
    ```json
    {
      "gameId": "string",
      "status": "canceled",
      "type": "string",
      "players": [
        {
          "id": "number",
          "type": "string",
          "name": "string"
        }
      ]
    }
    ```
    
    更新されたゲーム詳細を返します。
    
- **404 Not Found**
    
    ```json
    {
      "message": "Game not found"
    }
    ```
    
- **500 Internal Server Error**
    
    ```json
    {
      "message": "Internal server error"
    }
    ```
    

### **注記**

- `reason` は監査目的でログに残します。
- セッション存在を確認してからキャンセルします。
- 認証は計画中で現在無効化。
---

## English

# Games API Specification

This document describes the endpoints for managing game sessions.

---
## **POST `/api/games`**

**Description**

Creates a new game session.

### **Request**

- **Method**: `POST`
- **Path**: `/api/games`
- **Content-Type**: `application/json`
- **Body Schema**: `CreateGameRequestDtoSchema`
    - Defines the parameters required to create a game (e.g., game mode, player information).

### **Expected Form Fields**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | Game mode (`local_1v1`, `ai_1v1`, `tournament`) |
| `players` | array | ✅ | Array of player objects |

### **Player Object**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | Player type (`user`, `guest`, `ai`) |
| `userId` | number | Optional | User ID (required for `user` type) |
| `displayName` | string | Optional | Display name (required for `guest` type) |

### **Responses**

- **201 Created**
    
    ```json
    {
      "gameId": "string",
      "status": "waiting",
      "type": "string",
      "players": [
        {
          "id": "number",
          "type": "string",
          "name": "string"
        }
      ]
    }
    ```
    
    Returns the created game details.
    
- **400 Bad Request**
    
    ```json
    {
      "message": "Invalid input data: <error details>"
    }
    ```
    
    Validation errors (e.g., wrong player count for selected mode).
    
- **500 Internal Server Error**
    
    ```json
    {
      "message": "Internal server error"
    }
    ```
    

### **Notes**

- Validates player counts based on game mode (`local_1v1`, `ai_1v1`, etc.).
- Injects `gameRepository` into `GameManager`.
- Authentication is planned but currently disabled for testing.
---

## **GET `/api/games/:gameId`**

**Description**

Retrieves the current status of a game session.

### **Request**

- **Method**: `GET`
- **Path**: `/api/games/:gameId`
- **Path Parameters**:
    - `gameId` (string) – ID of the game session to retrieve.

### **Responses**

- **200 OK**
    
    ```json
    {
      "gameId": "string",
      "status": "string",
      "type": "string",
      "players": [
        {
          "id": "number",
          "type": "string",
          "name": "string"
        }
      ]
    }
    ```
    
    Returns session details including:
    
    - `gameId` (string)
    - `status` (string)
    - `type` (string)
    - `players` (array)
- **404 Not Found**
    
    ```json
    {
      "message": "Game not found"
    }
    ```
    
- **500 Internal Server Error**
    
    ```json
    {
      "message": "Internal server error"
    }
    ```
    

### **Notes**

- Checks active session in `GameManager`. Falls back to database lookup if absent.
- Authentication is planned but currently disabled.

---

## **POST `/api/games/:gameId/cancel`**

**Description**

Cancels an existing game session.

### **Request**

- **Method**: `POST`
- **Path**: `/api/games/:gameId/cancel`
- **Content-Type**: `application/json`
- **Path Parameters**:
    - `gameId` (string) – ID of the game session to cancel.

### **Expected Form Fields**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `gameId` | string | ✅ | ID of the game session |
| `reason` | string | Optional | Reason for cancellation (`user_exit`, `page_unload`, `network_error`, `manual_cancel`) |
- **Body Schema**:
    
    ```
    {
      reason?: 'user_exit' | 'page_unload' | 'network_error' | 'manual_cancel'
    }
    ```
    

### **Responses**

- **200 OK**
    
    ```json
    {
      "gameId": "string",
      "status": "canceled",
      "type": "string",
      "players": [
        {
          "id": "number",
          "type": "string",
          "name": "string"
        }
      ]
    }
    ```
    
    Returns the updated game session details.
    
- **404 Not Found**
    
    ```json
    {
      "message": "Game not found"
    }
    ```
    
- **500 Internal Server Error**
    
    ```json
    {
      "message": "Internal server error"
    }
    ```
    

### **Notes**

- Optional `reason` is logged for auditing.
- Ensures the session exists before cancellation.
- Authentication is planned but currently disabled.
---

## 한글

# Games API 명세

이 문서는 게임 세션 관리 엔드포인트를 설명합니다.

---
## **POST `/api/games`**

**설명**

새 게임 세션을 생성합니다.

### **요청**

- **Method**: `POST`
- **Path**: `/api/games`
- **Content-Type**: `application/json`
- **Body Schema**: `CreateGameRequestDtoSchema`
    - 게임 생성에 필요한 파라미터(모드, 플레이어 정보 등)

### **필수 필드**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | Game mode (`local_1v1`, `ai_1v1`, `tournament`) |
| `players` | array | ✅ | 플레이어 배열 |

### **Player Object**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 플레이어 타입 (`user`, `guest`, `ai`) |
| `userId` | number | Optional | 사용자 ID (`user` 타입 필수) |
| `displayName` | string | Optional | 표시 이름 (`guest` 타입 필수) |

### **응답**

- **201 Created**
    
    ```json
    {
      "gameId": "string",
      "status": "waiting",
      "type": "string",
      "players": [
        {
          "id": "number",
          "type": "string",
          "name": "string"
        }
      ]
    }
    ```
    
    생성된 게임 상세를 반환합니다.
    
- **400 Bad Request**
    
    ```json
    {
      "message": "Invalid input data: <error details>"
    }
    ```
    
    검증 오류.
    
- **500 Internal Server Error**
    
    ```json
    {
      "message": "Internal server error"
    }
    ```
    

### **참고**

- 게임 모드에 따라 플레이어 수를 검증합니다.
- `gameRepository` 를 `GameManager` 에 주입합니다.
- 인증은 계획 중이며 현재 테스트용으로 비활성화.
---

## **GET `/api/games/:gameId`**

**설명**

게임 세션의 현재 상태를 조회합니다.

### **요청**

- **Method**: `GET`
- **Path**: `/api/games/:gameId`
- **Path Parameters**:
    - `gameId` (string) – 조회할 게임 ID.

### **응답**

- **200 OK**
    
    ```json
    {
      "gameId": "string",
      "status": "string",
      "type": "string",
      "players": [
        {
          "id": "number",
          "type": "string",
          "name": "string"
        }
      ]
    }
    ```
    
    세션 상세를 반환합니다.
    
- **404 Not Found**
    
    ```json
    {
      "message": "Game not found"
    }
    ```
    
- **500 Internal Server Error**
    
    ```json
    {
      "message": "Internal server error"
    }
    ```
    

### **참고**

- `GameManager` 에 활성 세션이 없으면 DB 조회로 대체합니다.
- 인증은 계획 중이며 현재 비활성화.

---

## **POST `/api/games/:gameId/cancel`**

**설명**

기존 게임 세션을 취소합니다.

### **요청**

- **Method**: `POST`
- **Path**: `/api/games/:gameId/cancel`
- **Content-Type**: `application/json`
- **Path Parameters**:
    - `gameId` (string) – 취소할 게임 ID.

### **필수 필드**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `gameId` | string | ✅ | 게임 ID |
| `reason` | string | Optional | 취소 사유 (`user_exit`, `page_unload`, `network_error`, `manual_cancel`) |
- **Body Schema**:
    
    ```
    {
      reason?: 'user_exit' | 'page_unload' | 'network_error' | 'manual_cancel'
    }
    ```
    

### **응답**

- **200 OK**
    
    ```json
    {
      "gameId": "string",
      "status": "canceled",
      "type": "string",
      "players": [
        {
          "id": "number",
          "type": "string",
          "name": "string"
        }
      ]
    }
    ```
    
    업데이트된 게임 상세를 반환합니다.
    
- **404 Not Found**
    
    ```json
    {
      "message": "Game not found"
    }
    ```
    
- **500 Internal Server Error**
    
    ```json
    {
      "message": "Internal server error"
    }
    ```
    

### **참고**

- `reason` 은 감사 목적으로 로그됩니다.
- 세션 존재를 확인한 뒤 취소합니다.
- 인증은 계획 중이며 현재 비활성화.
---

[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# Game Websocket DTO ドキュメント

## **概要**

このドキュメントは、クライアントとサーバー間の通信に使用される WebSocket DTO (Data Transfer Object) の詳細を説明します。

---

# Client → Server

## **📌 WSClientMessage**

### **✅ 説明**

クライアントからサーバーへのすべてのメッセージのユニオン型。

### **📥 フィールド**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | メッセージ種別 (`player_input`, `player_ready`) |
| `data` | object | ✅ | メッセージ固有データ |

## **📌 WSPlayerInputMessage**

### **✅ 説明**

プレイヤー入力を通知するメッセージ。

### **📥 フィールド**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 固定値: `player_input` |
| `data` | object | ✅ | 入力情報 |
| `data.playerId` | number | ✅ | プレイヤー ID |
| `data.input` | object | ✅ | 入力内容 (例: `UP`, `DOWN`) |

## **📌 WSPlayerReadyMessage**

### **✅ 説明**

プレイヤー準備完了を通知するメッセージ。

### **📥 フィールド**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 固定値: `player_ready` |
| `data` | object | ✅ | 準備情報 |
| `data.playerId` | number | ✅ | プレイヤー ID |

---

# Server → Client

## **📌 WSServerMessage**

### **✅ 説明**

サーバーからクライアントへのすべてのメッセージのユニオン型。

### **📥 フィールド**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | メッセージ種別 (`game_state`, `game_event`, `error`, `connection_status`) |
| `data` | object | ✅ | メッセージ固有データ |

## **📌 WSGameStateMessage**

### **✅ 説明**

現在のゲーム状態を提供するメッセージ。

### **📥 フィールド**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 固定値: `game_state` |
| `data` | object | ✅ | ゲーム状態情報 |
| `data.ball` | object | ✅ | ボール位置 |
| `data.paddles` | object | ✅ | パドル位置 |
| `data.scores` | object | ✅ | スコア |

## **📌 WSGameEventMessage**

### **✅ 説明**

ゲームイベントを通知するメッセージ。

### **📥 フィールド**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 固定値: `game_event` |
| `data` | object | ✅ | イベント情報 |
| `data.event` | string | ✅ | イベント種別 (例: `game_end`) |
| `data.data` | object | Optional | 追加イベントデータ |

## **📌 WSErrorMessage**

### **✅ 説明**

エラーを通知するメッセージ。

### **📥 フィールド**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 固定値: `error` |
| `data` | object | ✅ | エラー情報 |
| `data.message` | string | ✅ | エラーメッセージ |
| `data.code` | string | Optional | エラーコード |

## **📌 WSConnectionStatusMessage**

### **✅ 説明**

接続状態を通知するメッセージ。

### **📥 フィールド**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 固定値: `connection_status` |
| `data` | object | ✅ | 接続情報 |
| `data.status` | string | ✅ | 接続状態 (`connected`, `disconnected`, `reconnected`) |
| `data.gameId` | string | ✅ | ゲームセッション ID |
| `data.playerId` | number | Optional | プレイヤー ID |
| `data.message` | string | Optional | 追加メッセージ |

---

## English

# Game Websocket DTO Document

## **Overview**

This document provides detailed information about the WebSocket DTOs (Data Transfer Objects) used for communication between the client and server.

---

# Client → Server

## **📌 WSClientMessage**

### **✅ Description**

Union type for all client-to-server messages.

### **📥 Fields**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | Message type (`player_input`, `player_ready`) |
| `data` | object | ✅ | Message-specific data |

## **📌 WSPlayerInputMessage**

### **✅ Description**

Message sent from the client to the server to indicate player input.

### **📥 Fields**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | Fixed value: `player_input` |
| `data` | object | ✅ | Contains player input details |
| `data.playerId` | number | ✅ | ID of the player |
| `data.input` | object | ✅ | Player input (e.g., `UP`, `DOWN`) |

## **📌 WSPlayerReadyMessage**

### **✅ Description**

Message sent from the client to the server to indicate player readiness.

### **📥 Fields**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | Fixed value: `player_ready` |
| `data` | object | ✅ | Contains readiness details |
| `data.playerId` | number | ✅ | ID of the player |

---

# Server → Client

## **📌 WSServerMessage**

### **✅ Description**

Union type for all server-to-client messages.

### **📥 Fields**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | Message type (`game_state`, `game_event`, `error`, `connection_status`) |
| `data` | object | ✅ | Message-specific data |

## **📌 WSGameStateMessage**

### **✅ Description**

Message sent from the server to the client to provide the current game state.

### **📥 Fields**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | Fixed value: `game_state` |
| `data` | object | ✅ | Contains game state details |
| `data.ball` | object | ✅ | Ball position |
| `data.paddles` | object | ✅ | Paddle positions |
| `data.scores` | object | ✅ | Player scores |

## **📌 WSGameEventMessage**

### **✅ Description**

Message sent from the server to the client to indicate game events.

### **📥 Fields**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | Fixed value: `game_event` |
| `data` | object | ✅ | Contains event details |
| `data.event` | string | ✅ | Event type (e.g., `game_end`) |
| `data.data` | object | Optional | Additional event data |

## **📌 WSErrorMessage**

### **✅ Description**

Message sent from the server to the client to indicate errors.

### **📥 Fields**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | Fixed value: `error` |
| `data` | object | ✅ | Contains error details |
| `data.message` | string | ✅ | Error message |
| `data.code` | string | Optional | Error code |

## **📌 WSConnectionStatusMessage**

### **✅ Description**

Message sent from the server to the client to indicate connection status.

### **📥 Fields**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | Fixed value: `connection_status` |
| `data` | object | ✅ | Contains connection details |
| `data.status` | string | ✅ | Connection status (`connected`, `disconnected`, `reconnected`) |
| `data.gameId` | string | ✅ | ID of the game session |
| `data.playerId` | number | Optional | ID of the player |
| `data.message` | string | Optional | Additional connection message |

---

## 한글

# Game Websocket DTO 문서

## **개요**

이 문서는 클라이언트와 서버 간 통신에 사용되는 WebSocket DTO(데이터 전송 객체)에 대한 정보를 제공합니다.

---

# Client → Server

## **📌 WSClientMessage**

### **✅ 설명**

클라이언트→서버 메시지의 유니온 타입입니다.

### **📥 필드**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 메시지 타입 (`player_input`, `player_ready`) |
| `data` | object | ✅ | 메시지별 데이터 |

## **📌 WSPlayerInputMessage**

### **✅ 설명**

플레이어 입력을 전달하는 메시지입니다.

### **📥 필드**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 고정값: `player_input` |
| `data` | object | ✅ | 입력 데이터 |
| `data.playerId` | number | ✅ | 플레이어 ID |
| `data.input` | object | ✅ | 입력 값 (예: `UP`, `DOWN`) |

## **📌 WSPlayerReadyMessage**

### **✅ 설명**

플레이어 준비 완료를 알리는 메시지입니다.

### **📥 필드**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 고정값: `player_ready` |
| `data` | object | ✅ | 준비 정보 |
| `data.playerId` | number | ✅ | 플레이어 ID |

---

# Server → Client

## **📌 WSServerMessage**

### **✅ 설명**

서버→클라이언트 메시지의 유니온 타입입니다.

### **📥 필드**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 메시지 타입 (`game_state`, `game_event`, `error`, `connection_status`) |
| `data` | object | ✅ | 메시지별 데이터 |

## **📌 WSGameStateMessage**

### **✅ 설명**

현재 게임 상태를 전달하는 메시지입니다.

### **📥 필드**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 고정값: `game_state` |
| `data` | object | ✅ | 게임 상태 정보 |
| `data.ball` | object | ✅ | 볼 위치 |
| `data.paddles` | object | ✅ | 패들 위치 |
| `data.scores` | object | ✅ | 점수 |

## **📌 WSGameEventMessage**

### **✅ 설명**

게임 이벤트를 알리는 메시지입니다.

### **📥 필드**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 고정값: `game_event` |
| `data` | object | ✅ | 이벤트 정보 |
| `data.event` | string | ✅ | 이벤트 타입 (예: `game_end`) |
| `data.data` | object | Optional | 추가 이벤트 데이터 |

## **📌 WSErrorMessage**

### **✅ 설명**

오류를 알리는 메시지입니다.

### **📥 필드**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 고정값: `error` |
| `data` | object | ✅ | 오류 상세 |
| `data.message` | string | ✅ | 오류 메시지 |
| `data.code` | string | Optional | 오류 코드 |

## **📌 WSConnectionStatusMessage**

### **✅ 설명**

연결 상태를 알리는 메시지입니다.

### **📥 필드**

| Field | Type | Required | Description |
| --- | --- | --- | --- |
| `type` | string | ✅ | 고정값: `connection_status` |
| `data` | object | ✅ | 연결 정보 |
| `data.status` | string | ✅ | 연결 상태 (`connected`, `disconnected`, `reconnected`) |
| `data.gameId` | string | ✅ | 게임 세션 ID |
| `data.playerId` | number | Optional | 플레이어 ID |
| `data.message` | string | Optional | 추가 메시지 |

---

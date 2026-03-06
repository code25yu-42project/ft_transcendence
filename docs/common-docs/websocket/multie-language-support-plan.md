[日本語](#日本語) | [English](#english) | [한글](#한글)

---

## 日本語

# 多言語対応実装計画

## 高度な戦略概要

コアコンセプトは、ユーザーに表示されるすべての文字列を言語別ファイル（例：`en.json`、`ko.json`、`fr.json`）に外部化し、ユーザーの言語設定に基づいて適切な翻訳をロードすることです。このプロセスは国際化（i18n）と呼ばれます。

### ステップバイステップ計画：

1. **i18nライブラリのインストール：**
   - `i18next`と`i18next-http-backend`を`frontend/package.json`に追加します。
   - ユーザーは`frontend`ディレクトリで`npm install`を実行する必要があります。

2. **クライアント側テキスト一覧の生成：**
   - 翻訳ファイルを作成する前に、`frontend/src/`ディレクトリ内のすべてのユーザー向けテキスト文字列を特定します。

3. **翻訳ファイルの作成：**
   - 新しいディレクトリを作成します：`frontend/public/locales/`
   - 内部にサポートされている各言語のサブディレクトリを作成します。

4. **i18nサービスの開発：**
   - 新しいファイル`frontend/src/services/i18n.ts`を作成します。

5. **UIコンポーネントへの翻訳統合：**
   - `frontend/src/components/`のすべてのコンポーネントをリファクタリングします。

6. **言語スイッチャーの実装：**
   - `frontend/src/commands/CommandHandler.ts`に新しいコマンドを追加します。

7. **変数エントリの処理：**
   - 動的文字列は`i18next`の補間機能を使用します。

### フェーズ2：バックエンド実装（サーバー側）

完全な体験のために、API応答も翻訳する必要があります。

1. **言語ネゴシエーションミドルウェア：**
   - Fastifyミドルウェアを追加してユーザーの言語を検出します。

2. **APIレスポンスのローカライズ：**
   - `backend/srcs/locales`ディレクトリを作成します。

---

## English

# Multi-Language Support Implementation Plan

## High-Level Strategy

The core idea is to externalize all user-facing strings into language-specific files (e.g., `en.json`, `ko.json`, `fr.json`) and load the appropriate translations based on user preference. This process is known as internationalization (i18n).

---

## Phase 1: Frontend Implementation (Client-Side)

The frontend will handle the bulk of the translation work. We will use the popular and lightweight `i18next` library to manage translations efficiently.

### Step-by-Step Plan:

1.  **Install i18n Libraries:**
    - Add `i18next` and `i18next-http-backend` to `frontend/package.json`.
    - The user will need to run `npm install` in the `frontend` directory.

2.  **Generate a List of All Client-Side Text:**
    - Before creating translation files, identify all user-facing text strings within the `frontend/src/` directory.
    - Create a comprehensive list, organized by file or module, detailing:
      - The file path.
      - The line number where the text is located.
      - The exact text content.
    - This list will serve as the basis for populating the `translation.json` files.

3.  **Create Translation Files:**
    - Create a new directory: `frontend/public/locales/`.
    - Inside, create subdirectories for each supported language (e.g., `en`, `ko`, `fr`).
    - Each directory will contain a `translation.json` file with key-value pairs.
      - **Example `en/translation.json`:**
        ```json
        {
          "welcome_message": "Welcome to ECHO PONG",
          "login_button": "Login"
        }
        ```
      - **Example `ko/translation.json`:**
        ```json
        {
          "welcome_message": "ECHO PONG에 오신 것을 환영합니다",
          "login_button": "로그인"
        }
        ```

4.  **Develop an i18n Service:**
    - Create a new file `frontend/src/services/i18n.ts`.
    - This service will initialize and configure `i18next` to:
        - Detect the user's language from `localStorage` or the browser's `navigator.language`.
        - Load the corresponding `translation.json` file.
        - Provide a simple `t(key)` function to retrieve translated strings.
        - Set a fallback language (e.g., English).

5.  **Integrate Translations into UI Components:**
    - Refactor all components in `frontend/src/components/` (e.g., `Terminal.ts`, `UserProfile.ts`, modals) to replace hardcoded text with calls to the `i18n.t('key')` function.

6.  **Implement a Language Switcher:**
    - Add a new command to `frontend/src/commands/CommandHandler.ts`, such as `lang <language_code>` (e.g., `lang ko`).
    - This command will change the active language, and `i18next` will automatically reload the UI with the new translations.

7.  **Handle Variable Entries:**
    - When integrating translations, dynamic strings (those with variables) will use `i18next`'s interpolation feature. Placeholders like `{{variableName}}` will be used in `translation.json` files, and dynamic values will be passed as an object to the `t()` function (e.g., `i18n.t('key', { variableName: 'value' })`).

---

## Phase 2: Backend Implementation (Server-Side)

For a complete experience, API responses (like error messages) should also be translated.

### Step-by-Step Plan:

1.  **Language Negotiation Middleware:**
    - Add a Fastify middleware to the backend to detect the user's preferred language from the `Accept-Language` header.
    - Attach the detected language to the `request` object.

2.  **Localize API Responses:**
    - Create a `backend/srcs/locales` directory with translation files, similar to the frontend.
    - Update API routes in `backend/srcs/routes/api/` to return translated messages based on the detected language.

This structured approach will result in a robust and easily maintainable multi-language system.

---

## 한글

# 다국어 지원 구현 계획

## 전략 개요

핵심 개념은 사용자에게 표시되는 모든 문자열을 언어별 파일(예: `en.json`, `ko.json`, `fr.json`)로 분리하고, 사용자 언어 설정에 맞춰 적절한 번역을 로드하는 것입니다. 이 과정을 국제화(i18n)라고 합니다.

---

## Phase 1: 프론트엔드 구현 (클라이언트)

프론트엔드가 번역 작업의 대부분을 처리하며, `i18next`를 사용해 효율적으로 관리합니다.

### 단계별 계획:

1. **i18n 라이브러리 설치:**
   - `i18next`와 `i18next-http-backend`를 `frontend/package.json`에 추가합니다.
   - `frontend` 디렉토리에서 `npm install`을 실행합니다.

2. **클라이언트 텍스트 목록화:**
   - `frontend/src/` 내 모든 사용자 노출 문자열을 식별합니다.

3. **번역 파일 생성:**
   - `frontend/public/locales/` 디렉토리를 생성합니다.
   - 각 언어별 하위 디렉토리를 생성합니다.

4. **i18n 서비스 개발:**
   - `frontend/src/services/i18n.ts` 파일을 생성합니다.

5. **UI 컴포넌트 통합:**
   - `frontend/src/components/` 내 모든 컴포넌트의 하드코딩 문자열을 `i18n.t('key')`로 교체합니다.

6. **언어 스위처 구현:**
   - `frontend/src/commands/CommandHandler.ts`에 `lang <language_code>` 명령을 추가합니다.

7. **변수 문자열 처리:**
   - 동적 문자열은 `i18next`의 보간 기능을 사용합니다.

---

## Phase 2: 백엔드 구현 (서버)

완전한 사용자 경험을 위해 API 응답도 번역되어야 합니다.

1. **언어 협상 미들웨어:**
   - `Accept-Language` 헤더로 사용자 언어를 감지하는 Fastify 미들웨어를 추가합니다.

2. **API 응답 로컬라이즈:**
   - `backend/srcs/locales` 디렉토리를 생성합니다.

---

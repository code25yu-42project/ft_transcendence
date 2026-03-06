# ft_transcendence Frontend - Project Overview and Architecture

[日本語](#日本語) | [English](#english) | [한글](#한글)


## English

# ft_transcendence Frontend - Project Overview and Architecture

## 🎯 Project Overview

**ft_transcendence** is the final web project for 42Seoul, a modern web application that provides real-time multiplayer Pong games and tournament systems. It combines a terminal-style CLI interface with modern web technologies to deliver a unique and engaging user experience.

### Project Vision
- **Modern Web Technologies**: Adherence to latest web standards using TypeScript, Tailwind CSS, and WebSocket
- **Real-time Multiplayer**: Real-time gaming experience through server-based game logic and WebSocket
- **Comprehensive User Management**: Complete user system including authentication, 2FA, and social features
- **Scalable Architecture**: Modular design for easy maintenance and feature expansion
- **Multi-language Support**: Accessibility through support for 3 languages (Korean, English, Japanese)
- **Terminal Aesthetics**: Developer-friendly CLI-style interface

### Core Requirements (PRD-based)
- **WEB-TYPESCRIPT**: Pure implementation using only TypeScript and Tailwind CSS
- **WEB-SPA-NAV**: SPA navigation that respects browser history
- **WEB-ERROR-FREE**: Robust error handling with no errors during user interactions
- **WEB-BROWSER-COMPAT**: Guaranteed proper functionality across multiple browsers
- **WEB-MULTI-LANG**: Support for minimum 3 languages with language switching functionality

## 🛠️ Technology Stack

### Core Technologies
- **TypeScript**: Primary language for type safety and enhanced developer experience
- **Vanilla JavaScript**: Pure implementation without framework dependencies
- **TailwindCSS**: Utility-first CSS framework for rapid UI development
- **HTML5 Canvas**: High-performance game rendering and animation
- **WebSocket**: Real-time game communication and multiplayer support
- **i18next**: Internationalization library for multi-language support

### Development Tools
- **HTTP Server**: Development server for serving static files
- **PostCSS**: CSS preprocessing and optimization
- **TypeScript Compiler**: Code compilation and type checking
- **Docker**: Containerized deployment environment

### Key Features
- **Terminal CLI**: Command-based user interface
- **Authentication System**: Local login, Google OAuth, 2FA support
- **Social Features**: Friend system, real-time notifications, online status tracking
- **Game Modes**: Local, online, and tournament mode support
- **User Profile**: Statistics tracking, match history, achievement system
- **Real-time Communication**: WebSocket-based game state synchronization

## 🏗️ Application Architecture

### Layered Architecture Pattern
The ft_transcendence frontend adopts a **layered architecture** to ensure separation of concerns and scalability:

```
┌─────────────────────────────────────────────────────────────┐
│                    Presentation Layer                       │
│   App.ts │ Terminal.ts │ GamePage.ts │ UserProfile.ts      │
└─────────────────────────────────────────────────────────────┘
                              │
┌─────────────────────────────────────────────────────────────┐
│                   Business Logic Layer                     │
│ AuthManager │ UIRenderer │ ModalManager │ GameManager     │
└─────────────────────────────────────────────────────────────┘
                              │
┌─────────────────────────────────────────────────────────────┐
│                     Service Layer                          │
│ ApiClient │ WebSocketService │ i18n │ Router │ GameClient │
└─────────────────────────────────────────────────────────────┘
                              │
┌─────────────────────────────────────────────────────────────┐
│                      Data Layer                            │
│        authStore        │      userProfileStore           │
└─────────────────────────────────────────────────────────────┘
```

### Overall System Architecture

```mermaid
graph TB
    subgraph "Frontend (TypeScript/Tailwind)"
        subgraph "Presentation Layer"
            A[App.ts<br/>Main Application]
            B[Terminal.ts<br/>CLI Interface]
            C[GamePage.ts<br/>Game Screen]
            D[UserProfile.ts<br/>Profile Display]
            E[Modals/*<br/>Modal System]
        end
        
        subgraph "Business Logic Layer"
            F[AuthManager.ts<br/>Authentication Management]
            G[UIRenderer.ts<br/>UI State Management]
            H[ModalManager.ts<br/>Modal Management]
            I[UserProfileManager.ts<br/>Profile Management]
        end
        
        subgraph "Service Layer"
            J[ApiClient.ts<br/>HTTP Communication]
            K[WebSocketService.ts<br/>Real-time Communication]
            L[GameClient.ts<br/>Game Logic]
            M[Router.ts<br/>SPA Routing]
            N[i18n.ts<br/>Multi-language Support]
        end
        
        subgraph "Data Layer"
            O[authStore.ts<br/>Authentication State]
            P[userProfileStore.ts<br/>User State]
        end
    end
    
    subgraph "Backend (Node.js/Fastify)"
        Q[REST API<br/>User/Game Management]
        R[WebSocket Server<br/>Real-time Gaming]
        S[SQLite Database<br/>Data Storage]
    end
    
    A --> F
    B --> F
    C --> L
    D --> I
    E --> H
    
    F --> J
    G --> J
    H --> J
    I --> J
    L --> K
    
    J --> Q
    K --> R
    Q --> S
    R --> S
    
    J --> O
    K --> P
    
    style A fill:#e3f2fd
    style F fill:#f3e5f5
    style J fill:#e8f5e8
    style O fill:#fff3e0
    style Q fill:#ffebee
    style R fill:#ffebee
    style S fill:#f3e5f5
```

## 🧩 Core Component Details

### 1. **App Component** (`src/components/App.ts`)
**Role**: Central controller and lifecycle manager for the application
**Key Responsibilities**:
- Dependency injection and initialization (acts as DI container)
- SPA routing setup and navigation handling
- Global state subscription and UI state synchronization
- Component communication mediation
- Application lifecycle event handling

```typescript
// Core structure
class App {
  // Dependency injection
  private router: Router
  private authManager: AuthManager
  private uiRenderer: UIRenderer
  
  // State subscription management
  private subscriptions: Array<() => void> = []
  
  constructor() {
    this.initializeDependencies()
    this.setupRouting()
    this.subscribeToStores()
  }
}
```

### 2. **Terminal Component** (`src/components/Terminal.ts`)
**Role**: CLI-style user interface
**Key Responsibilities**:
- Command parsing and execution
- Terminal-style output rendering
- Command history and auto-completion
- Keyboard event handling
- Multi-language message display

### 3. **GamePage Component** (`src/game/GamePage.ts`)
**Role**: Game screen management and game system integration
**Key Responsibilities**:
- Canvas-based game rendering
- Real-time game state synchronization
- Input handling and server transmission
- Tournament system integration
- Game mode-specific UI management

### 4. **AuthManager** (`src/managers/AuthManager.ts`)
**Role**: Authentication and user session management
**Key Responsibilities**:
- Login/logout flow handling
- Google OAuth integration
- 2FA authentication management
- JWT token management
- User state synchronization

## 🎮 Game System Architecture

### Game State Flow
```mermaid
stateDiagram-v2
    [*] --> Home
    Home --> Login : User Authentication
    Login --> MainMenu : Authentication Success
    MainMenu --> GameSetup : play command
    GameSetup --> LocalGame : Local Mode Selection
    GameSetup --> OnlineGame : Online Mode Selection
    GameSetup --> Tournament : Tournament Mode Selection
    
    LocalGame --> GameEnd : Game Complete
    OnlineGame --> GameEnd : Game Complete
    Tournament --> TournamentProgress : Next Round
    TournamentProgress --> Tournament : Continue
    TournamentProgress --> GameEnd : Tournament Complete
    
    GameEnd --> MainMenu : Return to Menu
    MainMenu --> Profile : profile command
    Profile --> MainMenu : Go Back
    MainMenu --> Home : Logout
    
    state LocalGame {
        [*] --> GameInit
        GameInit --> Playing
        Playing --> Paused
        Paused --> Playing
        Playing --> [*]
    }
    
    state OnlineGame {
        [*] --> Matchmaking
        Matchmaking --> GameWaiting
        GameWaiting --> GameProgress
        GameProgress --> [*]
    }
    
    state Tournament {
        [*] --> BracketCreation
        BracketCreation --> ParticipantWaiting
        ParticipantWaiting --> MatchProgress
        MatchProgress --> NextRound
        NextRound --> MatchProgress
        NextRound --> WinnerDetermination
        WinnerDetermination --> [*]
    }
```

### Real-time Communication Architecture
```mermaid
sequenceDiagram
    participant Client1
    participant Frontend
    participant WebSocketService
    participant BackendWS
    participant GameEngine
    participant Client2
    
    Client1->>Frontend: Game Input (Keyboard)
    Frontend->>WebSocketService: Process Input Event
    WebSocketService->>BackendWS: playerMove Message
    BackendWS->>GameEngine: Update Game State
    GameEngine->>GameEngine: Execute Physics Calculation
    GameEngine->>BackendWS: New Game State
    BackendWS->>Client1: gameState Broadcast
    BackendWS->>Client2: gameState Broadcast
    Frontend->>Frontend: Update Screen Rendering
```

## 🔄 State Management System

### Redux-like Pattern
ft_transcendence uses a custom state management system that provides a Redux-like pattern:

```typescript
// Store basic structure
abstract class BaseStore<T> {
  protected state: T
  private subscribers: Map<keyof T, Set<Function>>
  
  // State subscription
  subscribe<K extends keyof T>(key: K, callback: (value: T[K]) => void): () => void
  
  // Action dispatch
  dispatch(action: Action): void
  
  // Reducer (abstract method)
  protected abstract reducer(state: T, action: Action): T
}
```

### Main Stores

#### 1. **authStore** - Authentication State Management
```typescript
interface AuthState {
  user: User | null
  isAuthenticated: boolean
  isLoading: boolean
  error: string | null
  token: string | null
}

// Action types
type AuthAction = 
  | { type: 'LOGIN_START' }
  | { type: 'LOGIN_SUCCESS', payload: { user: User, token: string } }
  | { type: 'LOGIN_FAILURE', payload: { error: string } }
  | { type: 'LOGOUT' }
```

#### 2. **userProfileStore** - User Profile State
```typescript
interface UserProfileState {
  profile: UserProfile | null
  friends: Friend[]
  gameStats: GameStats
  matchHistory: Match[]
  isLoading: boolean
}
```

## 🌐 Service Layer Architecture

### API Communication System
```typescript
class ApiClient {
  // Specialized API services
  public auth: AuthApiService
  public user: UserApiService
  public friend: FriendApiService
  public game: GameApiService
  public tournament: TournamentApiService
  
  constructor() {
    this.initializeServices()
    this.setupInterceptors()
  }
}
```

### WebSocket Service
```typescript
class WebSocketService {
  private ws: WebSocket | null = null
  private eventHandlers: Map<string, Set<Function>>
  
  // Event-based communication
  on<T>(event: string, handler: (data: T) => void): () => void
  emit(event: string, data: any): void
  
  // Connection management
  connect(url: string): Promise<void>
  disconnect(): void
  reconnect(): void
}
```

## 🎨 UI/UX Design Philosophy

### Terminal Aesthetics
- **Color Palette**: 
  - Background: `#0a0a0a` (deep black)
  - Primary text: `#00ff00` (terminal green)
  - Accent: `#ffff00` (yellow)
  - Error: `#ff0000` (red)
  - Success: `#00ffff` (cyan)

- **Typography**: 
  - Primary: `JetBrains Mono, 'Courier New', monospace`
  - Size: Consistent monospace spacing
  - Style: Pixel-perfect rendering

- **Interaction Design**:
  - Keyboard-centric navigation
  - Command auto-completion
  - Fast keyboard shortcuts
  - Terminal-style animations

### Responsive Design Strategy
```css
/* Mobile-first approach */
.terminal-container {
  @apply w-full h-screen;
  
  /* Tablet */
  @apply md:max-w-4xl md:mx-auto md:my-8 md:h-auto;
  
  /* Desktop */
  @apply lg:max-w-6xl;
}

.game-canvas {
  @apply w-full h-64 md:h-96 lg:h-[500px];
}
```

## 🔧 Development Patterns and Best Practices

### Code Organization Principles
1. **Single Responsibility Principle**: Each class and function has only one responsibility
2. **Dependency Injection**: Explicit dependency management through constructors
3. **Interface Segregation**: Interface abstraction for testability
4. **Event-driven Architecture**: Event system for loose coupling

### Key Design Decisions
- **No Framework**: Pure TypeScript implementation for minimal bundle size
- **Type Safety**: Strong type system to prevent runtime errors
- **Component Encapsulation**: DOM and state encapsulation for each component
- **Service Layer Pattern**: Separation of business logic and presentation

### Performance Optimization Patterns
```typescript
// Rendering throttling
class OptimizedComponent {
  private renderScheduled = false
  
  update(): void {
    if (!this.renderScheduled) {
      this.renderScheduled = true
      requestAnimationFrame(() => {
        this.render()
        this.renderScheduled = false
      })
    }
  }
}

// Event delegation
class EventManager {
  setupGlobalHandlers(): void {
    document.addEventListener('click', this.handleGlobalClick.bind(this))
    document.addEventListener('keydown', this.handleGlobalKeydown.bind(this))
  }
}
```

## 🚀 Build and Deployment Pipeline

### Development Workflow
```bash
# Start development server
npm run dev

# Production build
npm run build

# Build preview
npm run preview

# Type checking
npm run typecheck
```

### Build Process
```mermaid
graph LR
    A[Source Code] --> B[TypeScript Compilation]
    B --> C[TailwindCSS Processing]
    C --> D[File Copy]
    D --> E[Optimization]
    E --> F[Deployment Ready]
    
    G[src/**/*.ts] --> B
    H[src/style.css] --> C
    I[public/*] --> D
    J[index.html] --> D
    
    B --> B1[Type Checking]
    B --> B2[JS Transformation]
    C --> C1[CSS Purging]
    C --> C2[Compression]
    E --> E1[File Compression]
    E --> E2[Tree Shaking]
```

### Docker Containerization
```dockerfile
# Frontend Dockerfile
FROM node:18-alpine as builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
EXPOSE 80
```

## 📈 Performance and Optimization

### Game Performance
- **60fps Target**: RequestAnimationFrame-based game loop
- **DOM Optimization**: Minimal DOM manipulation during gameplay
- **Memory Management**: Object pooling and garbage collection optimization
- **Network**: WebSocket message batching and compression

### Bundle Optimization
- **Code Splitting**: Module-based lazy loading
- **Tree Shaking**: Removal of unused code
- **Compression**: Gzip/Brotli compression utilization
- **Caching**: Aggressive browser caching strategy

## 🔮 Scalability and Future Plans

### Expandable Areas
1. **Game Modes**: Adding new game variations
2. **Social Features**: Chat, guild, ranking systems
3. **AI System**: More sophisticated AI opponents
4. **Mobile Support**: Touch-based interface
5. **Real-time Spectator**: Game spectating mode

### Architecture Benefits
- **Modular Design**: Independent feature development possible
- **Type Safety**: Safety guaranteed during refactoring
- **Testability**: Easy unit testing and integration testing
- **Performance Scalability**: Ability to optimize specific parts when needed

### Technical Debt Management
- **Regular Dependency Updates**: Security and performance improvements
- **Code Reviews**: Maintaining code quality
- **Performance Monitoring**: Real-time performance tracking
- **Documentation**: Continuous documentation updates

---

This architecture provides a solid foundation that meets the requirements of the ft_transcendence project while flexibly responding to future expansions and changes. Through clear layer separation and modular design, we have built a codebase that developers can easily understand and contribute to.

---

## 한글

# ft_transcendence 프론트엔드 - 프로젝트 개요 및 아키텍처

## 🎯 프로젝트 개요

**ft_transcendence** 는 42Seoul의 최종 웹 프로젝트로, 실시간 멀티플레이 Pong 게임과 토너먼트 시스템을 제공하는 모던 웹 애플리케이션입니다. 터미널 스타일 CLI 인터페이스와 최신 웹 기술을 결합해 독특하고 몰입감 있는 사용자 경험을 제공합니다.

### 프로젝트 비전
- **모던 웹 기술**: TypeScript, Tailwind CSS, WebSocket 기반 최신 표준 준수
- **실시간 멀티플레이**: 서버 기반 게임 로직과 WebSocket을 통한 실시간 경험
- **포괄적인 사용자 관리**: 인증, 2FA, 소셜 기능 포함
- **확장 가능한 아키텍처**: 유지보수와 확장에 유리한 모듈 설계
- **다국어 지원**: 한국어/영어/일본어 3개 언어 지원
- **터미널 감성**: 개발자 친화적인 CLI 스타일 UI

### 핵심 요구사항 (PRD 기반)
- **WEB-TYPESCRIPT**: TypeScript와 Tailwind CSS만 사용한 순수 구현
- **WEB-SPA-NAV**: 브라우저 히스토리를 존중하는 SPA 네비게이션
- **WEB-ERROR-FREE**: 사용자 상호작용 중 오류가 없는 견고한 처리
- **WEB-BROWSER-COMPAT**: 다양한 브라우저에서의 동작 보장
- **WEB-MULTI-LANG**: 3개 언어 이상과 언어 전환 기능

## 🛠️ 기술 스택

### 핵심 기술
- **TypeScript**: 타입 안정성과 개발 경험 향상
- **Vanilla JavaScript**: 프레임워크 없는 순수 구현
- **TailwindCSS**: 유틸리티 기반 CSS 프레임워크
- **HTML5 Canvas**: 고성능 게임 렌더링과 애니메이션
- **WebSocket**: 실시간 게임 통신 및 멀티플레이
- **i18next**: 다국어 국제화 라이브러리

### 개발 도구
- **HTTP Server**: 정적 파일 제공 개발 서버
- **PostCSS**: CSS 전처리 및 최적화
- **TypeScript Compiler**: 컴파일 및 타입 체크
- **Docker**: 컨테이너 배포 환경

### 주요 기능
- **Terminal CLI**: 커맨드 기반 UI
- **인증 시스템**: 로컬 로그인, Google OAuth, 2FA 지원
- **소셜 기능**: 친구 시스템, 실시간 알림, 온라인 상태 추적
- **게임 모드**: 로컬/온라인/토너먼트 지원
- **사용자 프로필**: 통계, 경기 기록, 업적
- **실시간 통신**: WebSocket 기반 상태 동기화

## 🏗️ 애플리케이션 아키텍처

### 레이어드 아키텍처 패턴
ft_transcendence 프론트엔드는 **레이어드 아키텍처** 를 사용해 관심사를 분리하고 확장성을 확보합니다:

```
┌─────────────────────────────────────────────────────────────┐
│                    Presentation Layer                       │
│   App.ts │ Terminal.ts │ GamePage.ts │ UserProfile.ts      │
└─────────────────────────────────────────────────────────────┘
                              │
┌─────────────────────────────────────────────────────────────┐
│                   Business Logic Layer                     │
│ AuthManager │ UIRenderer │ ModalManager │ GameManager     │
└─────────────────────────────────────────────────────────────┘
                              │
┌─────────────────────────────────────────────────────────────┐
│                     Service Layer                          │
│ ApiClient │ WebSocketService │ i18n │ Router │ GameClient │
└─────────────────────────────────────────────────────────────┘
                              │
┌─────────────────────────────────────────────────────────────┐
│                      Data Layer                            │
│        authStore        │      userProfileStore           │
└─────────────────────────────────────────────────────────────┘
```

### 전체 시스템 아키텍처

```mermaid
graph TB
    subgraph "Frontend (TypeScript/Tailwind)"
        subgraph "Presentation Layer"
            A[App.ts<br/>Main Application]
            B[Terminal.ts<br/>CLI Interface]
            C[GamePage.ts<br/>Game Screen]
            D[UserProfile.ts<br/>Profile Display]
            E[Modals/*<br/>Modal System]
        end
        
        subgraph "Business Logic Layer"
            F[AuthManager.ts<br/>Authentication Management]
            G[UIRenderer.ts<br/>UI State Management]
            H[ModalManager.ts<br/>Modal Management]
            I[UserProfileManager.ts<br/>Profile Management]
        end
        
        subgraph "Service Layer"
            J[ApiClient.ts<br/>HTTP Communication]
            K[WebSocketService.ts<br/>Real-time Communication]
            L[GameClient.ts<br/>Game Logic]
            M[Router.ts<br/>SPA Routing]
            N[i18n.ts<br/>Multi-language Support]
        end
        
        subgraph "Data Layer"
            O[authStore.ts<br/>Authentication State]
            P[userProfileStore.ts<br/>User State]
        end
    end
    
    subgraph "Backend (Node.js/Fastify)"
        Q[REST API<br/>User/Game Management]
        R[WebSocket Server<br/>Real-time Gaming]
        S[SQLite Database<br/>Data Storage]
    end
    
    A --> F
    B --> F
    C --> L
    D --> I
    E --> H
    
    F --> J
    G --> J
    H --> J
    I --> J
    L --> K
    
    J --> Q
    K --> R
    Q --> S
    R --> S
    
    J --> O
    K --> P
    
    style A fill:#e3f2fd
    style F fill:#f3e5f5
    style J fill:#e8f5e8
    style O fill:#fff3e0
    style Q fill:#ffebee
    style R fill:#ffebee
    style S fill:#f3e5f5
```

## 🧩 핵심 컴포넌트 상세

### 1. **App Component** (`src/components/App.ts`)
**역할**: 애플리케이션의 중앙 컨트롤러 및 라이프사이클 관리자
**주요 책임**:
- 의존성 주입 및 초기화 (DI 컨테이너)
- SPA 라우팅 설정 및 내비게이션 처리
- 글로벌 상태 구독 및 UI 동기화
- 컴포넌트 간 통신 중재
- 애플리케이션 라이프사이클 이벤트 처리

```typescript
// Core structure
class App {
  // Dependency injection
  private router: Router
  private authManager: AuthManager
  private uiRenderer: UIRenderer
  
  // State subscription management
  private subscriptions: Array<() => void> = []
  
  constructor() {
    this.initializeDependencies()
    this.setupRouting()
    this.subscribeToStores()
  }
}
```

### 2. **Terminal Component** (`src/components/Terminal.ts`)
**역할**: CLI 스타일 사용자 인터페이스
**주요 책임**:
- 커맨드 파싱 및 실행
- 터미널 출력 렌더링
- 커맨드 히스토리 및 자동완성
- 키보드 이벤트 처리
- 다국어 메시지 표시

### 3. **GamePage Component** (`src/game/GamePage.ts`)
**역할**: 게임 화면 관리 및 게임 시스템 통합
**주요 책임**:
- Canvas 기반 렌더링
- 실시간 상태 동기화
- 입력 처리 및 서버 전송
- 토너먼트 시스템 통합
- 모드별 UI 관리

### 4. **AuthManager** (`src/managers/AuthManager.ts`)
**역할**: 인증 및 사용자 세션 관리
**주요 책임**:
- 로그인/로그아웃 플로우 처리
- Google OAuth 연동
- 2FA 인증 관리
- JWT 토큰 관리
- 사용자 상태 동기화

## 🎮 게임 시스템 아키텍처

### 게임 상태 흐름
```mermaid
stateDiagram-v2
    [*] --> Home
    Home --> Login : User Authentication
    Login --> MainMenu : Authentication Success
    MainMenu --> GameSetup : play command
    GameSetup --> LocalGame : Local Mode Selection
    GameSetup --> OnlineGame : Online Mode Selection
    GameSetup --> Tournament : Tournament Mode Selection
    
    LocalGame --> GameEnd : Game Complete
    OnlineGame --> GameEnd : Game Complete
    Tournament --> TournamentProgress : Next Round
    TournamentProgress --> Tournament : Continue
    TournamentProgress --> GameEnd : Tournament Complete
    
    GameEnd --> MainMenu : Return to Menu
    MainMenu --> Profile : profile command
    Profile --> MainMenu : Go Back
    MainMenu --> Home : Logout
    
    state LocalGame {
        [*] --> GameInit
        GameInit --> Playing
        Playing --> Paused
        Paused --> Playing
        Playing --> [*]
    }
    
    state OnlineGame {
        [*] --> Matchmaking
        Matchmaking --> GameWaiting
        GameWaiting --> GameProgress
        GameProgress --> [*]
    }
    
    state Tournament {
        [*] --> BracketCreation
        BracketCreation --> ParticipantWaiting
        ParticipantWaiting --> MatchProgress
        MatchProgress --> NextRound
        NextRound --> MatchProgress
        NextRound --> WinnerDetermination
        WinnerDetermination --> [*]
    }
```

### 실시간 통신 아키텍처
```mermaid
sequenceDiagram
    participant Client1
    participant Frontend
    participant WebSocketService
    participant BackendWS
    participant GameEngine
    participant Client2
    
    Client1->>Frontend: Game Input (Keyboard)
    Frontend->>WebSocketService: Process Input Event
    WebSocketService->>BackendWS: playerMove Message
    BackendWS->>GameEngine: Update Game State
    GameEngine->>GameEngine: Execute Physics Calculation
    GameEngine->>BackendWS: New Game State
    BackendWS->>Client1: gameState Broadcast
    BackendWS->>Client2: gameState Broadcast
    Frontend->>Frontend: Update Screen Rendering
```

## 🔄 상태 관리 시스템

### Redux 유사 패턴
ft_transcendence는 Redux 유사 패턴을 제공하는 커스텀 상태 관리 시스템을 사용합니다:

```typescript
// Store basic structure
abstract class BaseStore<T> {
  protected state: T
  private subscribers: Map<keyof T, Set<Function>>
  
  // State subscription
  subscribe<K extends keyof T>(key: K, callback: (value: T[K]) => void): () => void
  
  // Action dispatch
  dispatch(action: Action): void
  
  // Reducer (abstract method)
  protected abstract reducer(state: T, action: Action): T
}
```

### 주요 스토어

#### 1. **authStore** - 인증 상태 관리
```typescript
interface AuthState {
  user: User | null
  isAuthenticated: boolean
  isLoading: boolean
  error: string | null
  token: string | null
}

// Action types
type AuthAction = 
  | { type: 'LOGIN_START' }
  | { type: 'LOGIN_SUCCESS', payload: { user: User, token: string } }
  | { type: 'LOGIN_FAILURE', payload: { error: string } }
  | { type: 'LOGOUT' }
```

#### 2. **userProfileStore** - 사용자 프로필 상태
```typescript
interface UserProfileState {
  profile: UserProfile | null
  friends: Friend[]
  gameStats: GameStats
  matchHistory: Match[]
  isLoading: boolean
}
```

## 🌐 서비스 레이어 아키텍처

### API 통신 시스템
```typescript
class ApiClient {
  // Specialized API services
  public auth: AuthApiService
  public user: UserApiService
  public friend: FriendApiService
  public game: GameApiService
  public tournament: TournamentApiService
  
  constructor() {
    this.initializeServices()
    this.setupInterceptors()
  }
}
```

### WebSocket 서비스
```typescript
class WebSocketService {
  private ws: WebSocket | null = null
  private eventHandlers: Map<string, Set<Function>>
  
  // Event-based communication
  on<T>(event: string, handler: (data: T) => void): () => void
  emit(event: string, data: any): void
  
  // Connection management
  connect(url: string): Promise<void>
  disconnect(): void
  reconnect(): void
}
```

## 🎨 UI/UX 디자인 철학

### 터미널 감성
- **컬러 팔레트**: 
  - 배경: `#0a0a0a` (딥 블랙)
  - 기본 텍스트: `#00ff00` (터미널 그린)
  - 강조: `#ffff00` (옐로우)
  - 오류: `#ff0000` (레드)
  - 성공: `#00ffff` (시안)

- **타이포그래피**: 
  - 기본: `JetBrains Mono, 'Courier New', monospace`
  - 크기: 일관된 모노스페이스 간격
  - 스타일: 픽셀 퍼펙트 렌더링

- **상호작용 디자인**:
  - 키보드 중심 내비게이션
  - 커맨드 자동완성
  - 빠른 단축키
  - 터미널 스타일 애니메이션

### 반응형 디자인 전략
```css
/* Mobile-first approach */
.terminal-container {
  @apply w-full h-screen;
  
  /* Tablet */
  @apply md:max-w-4xl md:mx-auto md:my-8 md:h-auto;
  
  /* Desktop */
  @apply lg:max-w-6xl;
}

.game-canvas {
  @apply w-full h-64 md:h-96 lg:h-[500px];
}
```

## 🔧 개발 패턴 및 베스트 프랙티스

### 코드 구성 원칙
1. **단일 책임 원칙**: 각 클래스/함수는 하나의 책임만 가짐
2. **의존성 주입**: 생성자를 통한 명시적 의존성 관리
3. **인터페이스 분리**: 테스트 용이성을 위한 추상화
4. **이벤트 기반 아키텍처**: 느슨한 결합을 위한 이벤트 시스템

### 주요 설계 결정
- **프레임워크 없음**: 최소 번들을 위한 순수 TypeScript 구현
- **타입 안정성**: 런타임 오류 방지
- **컴포넌트 캡슐화**: DOM/상태 캡슐화
- **서비스 레이어 패턴**: 비즈니스 로직과 표현 분리

### 성능 최적화 패턴
```typescript
// Rendering throttling
class OptimizedComponent {
  private renderScheduled = false
  
  update(): void {
    if (!this.renderScheduled) {
      this.renderScheduled = true
      requestAnimationFrame(() => {
        this.render()
        this.renderScheduled = false
      })
    }
  }
}

// Event delegation
class EventManager {
  setupGlobalHandlers(): void {
    document.addEventListener('click', this.handleGlobalClick.bind(this))
    document.addEventListener('keydown', this.handleGlobalKeydown.bind(this))
  }
}
```

## 🚀 빌드 및 배포 파이프라인

### 개발 워크플로우
```bash
# Start development server
npm run dev

# Production build
npm run build

# Build preview
npm run preview

# Type checking
npm run typecheck
```

### 빌드 프로세스
```mermaid
graph LR
    A[Source Code] --> B[TypeScript Compilation]
    B --> C[TailwindCSS Processing]
    C --> D[File Copy]
    D --> E[Optimization]
    E --> F[Deployment Ready]
    
    G[src/**/*.ts] --> B
    H[src/style.css] --> C
    I[public/*] --> D
    J[index.html] --> D
    
    B --> B1[Type Checking]
    B --> B2[JS Transformation]
    C --> C1[CSS Purging]
    C --> C2[Compression]
    E --> E1[File Compression]
    E --> E2[Tree Shaking]
```

### Docker 컨테이너화
```dockerfile
# Frontend Dockerfile
FROM node:18-alpine as builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
EXPOSE 80
```

## 📈 성능 및 최적화

### 게임 성능
- **60fps 목표**: requestAnimationFrame 기반 게임 루프
- **DOM 최적화**: 최소한의 DOM 변경
- **메모리 관리**: 오브젝트 풀과 GC 최적화
- **네트워크**: WebSocket 메시지 배칭/압축

### 번들 최적화
- **코드 스플리팅**: 모듈 단위 지연 로딩
- **Tree Shaking**: 미사용 코드 제거
- **Compression**: Gzip/Brotli 압축
- **Caching**: 공격적인 브라우저 캐싱 전략

## 🔮 확장성 및 향후 계획

### 확장 가능한 영역
1. **게임 모드**: 신규 게임 변형 추가
2. **소셜 기능**: 채팅, 길드, 랭킹
3. **AI 시스템**: 고도화된 AI 상대
4. **모바일 지원**: 터치 기반 UI
5. **실시간 관전**: 게임 관전 모드

### 아키텍처 장점
- **모듈 설계**: 독립적인 기능 개발 가능
- **타입 안정성**: 리팩터링 시 안전성 확보
- **테스트 용이성**: 단위/통합 테스트 용이
- **성능 확장성**: 필요한 부분만 최적화 가능

### 기술 부채 관리
- **정기 의존성 업데이트**: 보안/성능 개선
- **코드 리뷰**: 품질 유지
- **성능 모니터링**: 실시간 성능 추적
- **문서화**: 지속적인 문서 업데이트

---

이 아키텍처는 ft_transcendence 프로젝트 요구사항을 충족하면서도 향후 확장과 변화에 유연하게 대응할 수 있는 기반을 제공합니다. 명확한 레이어 분리와 모듈 설계를 통해 개발자가 쉽게 이해하고 기여할 수 있는 코드베이스를 구축했습니다.

---

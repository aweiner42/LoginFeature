# LoginFeature

## Modernization Case Study

This repository also serves as a **modernization reference example** for transforming a legacy, tightly coupled login flow into a reusable Swift Package feature.

The approach demonstrates:
- Boundary extraction from monolithic app code
- SwiftUI UI modernization
- Dependency injection through host-owned composition
- Domain contracts with adapter-based implementations
- Incremental migration with lower delivery risk

Supporting diagrams are included in:

```text
CASE-Images/
```

Overview image:

```text
CASE-Images/Modernization Case Study – LoginFeature.jpg
```

---

LoginFeature is a **reusable SwiftUI login feature module** designed to be embedded into multiple iOS applications.  
It encapsulates authentication UI, state handling, and backend integration behind a clean, composable interface,  
while exposing authentication results back to the host app via bindings or callbacks.

This repository is intentionally structured to demonstrate **architecture-first development**, where boundaries,  
contracts, and responsibilities are defined before implementation details.

---

## Purpose

This project serves three goals:

1. **Reusable Feature Package**  
   A self-contained login feature that can be dropped into host apps without leaking implementation details.

2. **Architecture Demonstration**  
   Show clear separation between:
   - UI
   - Domain contracts
   - Infrastructure implementations
   - App composition / dependency injection

3. **Interview / Demo Reference**  
   A lightweight but realistic example of how a senior iOS engineer approaches:
   - Feature modeling
   - Dependency inversion
   - Testability
   - Incremental implementation

---

## High-Level Architecture

The feature follows a layered, dependency-inverted design:

- **Domain**
  - Pure models and protocols
  - No SwiftUI, no networking, no persistence
- **UI**
  - SwiftUI views and view models
  - Depends only on Domain protocols
- **Infrastructure**
  - Concrete implementations (stubs, network services, storage)
  - Implements Domain protocols
- **App / Composition**
  - Wires dependencies together
  - Injects implementations into the feature

This mirrors common Clean / Hexagonal Architecture patterns while remaining pragmatic for iOS development.

---

## Feature Overview

The LoginFeature presents a compact login control that:

- Displays current authentication state (logged in / logged out)
- Expands into a login form when interacted with
- Performs authentication through injected services
- Emits session state back to the host application

The feature owns the full login flow and exposes session changes back to the host application via an injected callback  
(`onSessionChanged`) or a bound `AuthSession?` value.

---

## Repository Structure

```
LoginFeature/
├── Sources/
│   ├── Domain/
│   │   ├── AuthSession.swift
│   │   ├── AuthError.swift
│   │   ├── AuthService.swift
│   │   └── SessionStore.swift
│   ├── UI/
│   │   ├── LoginFeatureView.swift
│   │   └── LoginViewModel.swift
│   ├── Infrastructure/
│   │   ├── StubAuthService.swift
│   │   └── InMemorySessionStore.swift
│   └── LoginFeature.swift
└── README.md
```

---

## Sample Host App

This repository includes a lightweight example application demonstrating how to embed
`LoginFeature` into a real host app.

The sample app illustrates:

- A composition root (`AppShell`)
- Host-owned implementations of feature ports
- Dependency injection into `LoginFeatureView`
- Session propagation back to the host UI

Location:

```
SampleHostApp/
```

The sample app is intentionally minimal and exists solely to demonstrate correct wiring
and lifecycle ownership. It is **not** part of the Swift package itself.

> Note: The Swift module name is intentionally lowercase (`loginfeature`) and must be imported using `import loginfeature`.

---

## Getting Started

### Using the Feature in a Host App

1. Add the package as a local or remote Swift Package dependency.
2. Import the module:

```swift
import loginfeature
```

3. Own the authenticated session in the host and embed the feature:

```swift
struct ContentView: View {
    @State private var session: AuthSession? = nil

    let authService: AuthService
    let sessionStore: SessionStore

    var body: some View {
        LoginFeatureView(
            session: $session,
            authService: authService,
            sessionStore: sessionStore
        )
    }
}
```

The host application is responsible for providing concrete implementations of
`AuthService` and `SessionStore` and for deciding how the resulting `AuthSession`
is used elsewhere in the app.

---

## Status

✅ **Green Build / Working Preview**

The core LoginFeature is complete and compiles successfully as a reusable Swift Package.  
Current capabilities include:

- Working SwiftUI login UI with expandable panel
- View model–driven state machine
- Dependency-injected `AuthService` and `SessionStore`
- Session restoration on launch
- Session propagation back to the host app
- Fully functional SwiftUI Preview using stub infrastructure

Further enhancements (network-backed auth, persistence, analytics) can be layered on without changing the public API.

---

## How This Repo Is Intended to Be Used

- As a standalone Swift Package
- Imported into a host app via Swift Package Manager
- Composed by the host application using dependency injection
- As a reference implementation aligned with architecture diagrams modeled in Visual Paradigm

---

## Design Notes

This feature was modeled using Visual Paradigm before implementation, including:  
- Use cases  
- Package boundaries  
- Domain contracts (ports)  
- UI composition and responsibilities  

The resulting code intentionally mirrors those diagrams while adopting SwiftUI-idiomatic patterns  
(e.g. bindings and closures instead of explicit sink interfaces).

---

## Out of Scope (By Design)

This feature intentionally does not include:

- Networking or backend-specific authentication logic
- Keychain or persistent credential storage
- Analytics or logging frameworks
- UI branding or styling opinions

These concerns are expected to be provided by the host application via injected
implementations.

---

## License

Private / internal use.

---

## Author

Alan Weiner  
SIME Corp

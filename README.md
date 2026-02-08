# LoginFeature

LoginFeature is a **reusable SwiftUI login component** designed to be embedded into multiple iOS applications.  
It encapsulates authentication UI, state handling, and backend integration behind a clean, composable interface.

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

The feature owns the full login flow and exposes results via bindings or protocol-based callbacks.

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

> File contents are initially minimal by design.  
> Structure and naming are established before behavior is implemented.

---

## Status

🚧 **In Progress**

The repository currently focuses on:
- Defining contracts
- Establishing boundaries
- Preparing for incremental implementation

---

## How This Repo Is Intended to Be Used

- As a standalone Swift Package
- Imported into a host app via Swift Package Manager
- Composed by the host application using dependency injection

---

## License

Private / internal use.

---

## Author

Alan Weiner  
SIME Corp

//
//  AuthError.swift
//  LoginFeature
//
//  Created by Alan on 2/8/26.
//

import Foundation

/// Public, user-presentable authentication errors for the LoginFeature.
public enum AuthError: Error, Equatable {
    case invalidCredentials
    case networkUnavailable
    case server(message: String)
    case cancelled
    case unknown(message: String)

    /// A short, user-presentable message (can be surfaced in the UI).
    public var message: String {
        switch self {
        case .invalidCredentials:
            return "Invalid email or password."
        case .networkUnavailable:
            return "Network unavailable. Please try again."
        case .server(let message):
            return message
        case .cancelled:
            return "Cancelled."
        case .unknown(let message):
            return message
        }
    }

    /// Best-effort mapping from an arbitrary error.
    public static func from(_ error: Error) -> AuthError {
        // Preserve AuthError if it already is one.
        if let authError = error as? AuthError { return authError }

        // Try to map common Foundation errors.
        let nsError = error as NSError
        if nsError.domain == NSURLErrorDomain {
            switch nsError.code {
            case NSURLErrorNotConnectedToInternet, NSURLErrorNetworkConnectionLost, NSURLErrorTimedOut:
                return .networkUnavailable
            case NSURLErrorCancelled:
                return .cancelled
            default:
                return .unknown(message: nsError.localizedDescription)
            }
        }

        return .unknown(message: nsError.localizedDescription)
    }
}

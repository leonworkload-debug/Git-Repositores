//
//  NetworkError.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

enum NetworkError: Error {
    case invalidURL
    case noData
    case decodingError
    case serverError(Int)
    case rateLimitExceeded
    case unknown

    var localizedDescription: String {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .noData:
            return "No data received"
        case .decodingError:
            return "Failed to decode response"
        case .serverError(let code):
            return "Server error with code: \(code)"
        case .unknown:
            return "Unknown error occurred"
        case .rateLimitExceeded:
            return "Rate limit exceeded"
        }
    }
}

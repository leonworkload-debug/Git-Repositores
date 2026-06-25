//
//  NetworkServiceProtocol.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

protocol NetworkServiceProtocol {
    func fetch<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}

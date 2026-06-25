//
//  GitHubRepositoryProtocol.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

protocol GitHubRepositoryProtocol {
    func fetchRepositories() async throws -> [Repository]
    func fetchLastCommit(owner: String, repository: String) async throws -> Commit?
}

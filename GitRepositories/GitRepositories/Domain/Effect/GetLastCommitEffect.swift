//
//  GetLastCommitEffect.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import Foundation

final class GetLastCommitEffect {
    private let gitHubRepository: GitHubRepositoryProtocol

    init(gitHubRepository: GitHubRepositoryProtocol) {
        self.gitHubRepository = gitHubRepository
    }
}

extension GetLastCommitEffect: EffectProtocol {
    typealias EffectResult = Commit?
    typealias Params = GetLastCommitEffectParams

    func execute(params: Params) async -> Result<EffectResult, Error> {
        // Intentional sleep for mocked return
//        try? await Task.sleep(nanoseconds: 1_000_000_000)
//        return .success(MockData.mockCommit)
        
        do {
            let result = try await gitHubRepository.fetchLastCommit(
                owner: params.owner,
                repository: params.repository)

            return .success(result)
        } catch {
            return .failure(error)
        }
    }
}

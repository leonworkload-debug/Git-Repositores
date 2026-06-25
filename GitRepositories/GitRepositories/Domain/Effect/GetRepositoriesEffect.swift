//
//  GetRepositories.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

final class GetRepositoriesEffect {
    private let gitHubRepository: GitHubRepositoryProtocol

    init(gitHubRepository: GitHubRepositoryProtocol) {
        self.gitHubRepository = gitHubRepository
    }
}

extension GetRepositoriesEffect: EffectProtocol {
    typealias EffectResult = [Repository]
    typealias Params = Void

    func execute(params: Params) async -> Result<EffectResult, Error> {
        // Intentional sleep for mocked return
//        try? await Task.sleep(nanoseconds: 2_500_000_000)
//        return .success(MockData.getMockRepositories())

        do {
            let result = try await gitHubRepository.fetchRepositories()
            return .success(result)
        } catch {
            return .failure(error)
        }
    }
}

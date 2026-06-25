//
//  DependencyContainer.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import Foundation

final class DependencyContainer {

    private let networkService: NetworkServiceProtocol
    private let gitHubRepository: GitHubRepositoryProtocol

    init() {
        self.networkService = NetworkService()
        self.gitHubRepository = GitHubRepository(networkService: networkService)
    }

    func makeRepositoryListViewController() -> RepositoryListViewController {
        RepositoryListViewController(viewModel: makeRepositoryListViewModel())
    }

    private func makeGetRepositoriesEffect() -> GetRepositoriesEffect {
        GetRepositoriesEffect(gitHubRepository: gitHubRepository)
    }

    private func makeGetLastCommitEffect() -> GetLastCommitEffect {
        GetLastCommitEffect(gitHubRepository: gitHubRepository)
    }

    private func makeRepositoryListViewModel() -> RepositoryListViewModel {
        RepositoryListViewModel(
            getRepositoriesEffect: makeGetRepositoriesEffect(),
            getLastCommitEffect: makeGetLastCommitEffect()
        )
    }
}

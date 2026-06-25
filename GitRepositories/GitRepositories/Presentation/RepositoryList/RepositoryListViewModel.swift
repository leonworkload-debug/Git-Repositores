//
//  RepositoryListViewModel.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import Foundation
import Combine

class RepositoryListViewModel {

    @Published var repositories: [Repository] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let getRepositoriesEffect: GetRepositoriesEffectType
    private let getLastCommitEffect: GetLastCommitEffectType

    private var alreadyFetchedCommits: Set<Int> = []
    private var pendingTasks: [Int: Task<Void, Never>] = [:]

    typealias GetRepositoriesEffectType = any EffectProtocol<Void,[Repository]>
    typealias GetLastCommitEffectType = any EffectProtocol<GetLastCommitEffectParams,Commit?>

    init(
        getRepositoriesEffect: GetRepositoriesEffectType,
        getLastCommitEffect: GetLastCommitEffectType)
    {
        self.getRepositoriesEffect = getRepositoriesEffect
        self.getLastCommitEffect = getLastCommitEffect
    }

    @MainActor
    func getRepositories() {
        guard !isLoading else { return }
        isLoading = true

        Task {
            let result = await getRepositoriesEffect.execute(params: ())

            switch result {
            case .success(let repositories):
                setRepositories(repositories)
            case .failure(let error):
                setErrorMessage(error.localizedDescription)
            }
        }
    }

    func startPrefetchCommit(indexPaths: [IndexPath]) {
        for indexPath in indexPaths {
            fetchCommitIfNeeded(at: indexPath.row)
        }
    }

    func cancelFetch(for indexPaths: [IndexPath]) {
        for indexPath in indexPaths {
            let index = indexPath.row
            guard
                index < repositories.count,
                pendingTasks[index] != nil
            else {
                continue
            }
            pendingTasks[index]?.cancel()
            pendingTasks.removeValue(forKey: index)
        }
    }

    func fetchCommitIfNeeded(at index: Int) {
        guard index < repositories.count,
              !alreadyFetchedCommits.contains(index),
              pendingTasks[index] == nil
        else {
            return
        }

        let repo = repositories[index]

        let task = Task {
            let result = await getLastCommitEffect.execute(params: .init(owner: repo.ownerName, repository: repo.name))
            guard !Task.isCancelled else {
                return
            }

            switch result {
            case .success(let lastCommit):
                await setLastCommit(index: index, lastCommit: lastCommit)
            case .failure:
                await setCommitFetchFailed(index: index)
            }
        }

        pendingTasks[index] = task
    }

    func retryFetchCommit(index: Int) {
        // TODO: Add retry logic
        print("Retry fetch commit for \(index)")
    }

    private func handleFinishedTask(index: Int) {
        alreadyFetchedCommits.insert(index)
        pendingTasks.removeValue(forKey: index)
    }

    @MainActor
    private func setCommitFetchFailed(index: Int) {
        handleFinishedTask(index: index)
        guard index < repositories.count else { return }
        repositories[index].commitFetchFailed = true
    }

    @MainActor
    private func setLastCommit(index: Int, lastCommit: Commit?) {
        handleFinishedTask(index: index)
        guard index < repositories.count else { return }
        repositories[index].lastCommit = lastCommit
    }

    @MainActor
    private func setRepositories(_ repositories: [Repository]) {
        self.repositories = repositories
        self.isLoading = false
    }

    @MainActor
    private func setErrorMessage(_ errorMessage: String) {
        self.errorMessage = errorMessage
        self.isLoading = false
    }
}

//
//  GitHubRepository.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import Foundation

final class GitHubRepository {
    private let networkService: NetworkServiceProtocol

    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: date, relativeTo: Date())
    }
}

extension GitHubRepository: GitHubRepositoryProtocol {
    func fetchRepositories() async throws -> [Repository] {
        let repositoriesDTO: [RepositoryDTO] = try await networkService.fetch(.repositories())
        let mappedRepositories: [Repository] = repositoriesDTO.compactMap { repo in
            Repository(
                id: repo.id,
                name: repo.name,
                fullName: repo.fullName,
                description: repo.description,
                ownerName: repo.owner.login,
                starsCount: repo.stargazersCount,
                forksCount: repo.forksCount,
                language: repo.language)
        }

        return mappedRepositories
    }

    func fetchLastCommit(owner: String, repository: String) async throws -> Commit? {
        let commitsDTO: [CommitDTO] = try await networkService.fetch(.commits(owner: owner, repo: repository))

        let sortedCommitsByDate = commitsDTO.sorted(by: {$0.commit.author.date < $1.commit.author.date})
        guard let latestCommit = sortedCommitsByDate.first else { return nil }

        return Commit(
            sha: latestCommit.sha,
            message: latestCommit.commit.message,
            authorName: latestCommit.commit.author.name,
            date: formatDate(latestCommit.commit.author.date))
    }

}

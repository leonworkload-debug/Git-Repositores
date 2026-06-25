//
//  Endpoint.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import Foundation

enum Endpoint {
    case repositories(user: String = "mralexgray")
    case commits(owner: String, repo: String)

    var url: URL? {
        switch self {
        case .repositories(let user):
            return URL(string: "https://api.github.com/users/\(user)/repos")

        case .commits(let owner, let repo):
            return URL(string: "https://api.github.com/repos/\(owner)/\(repo)/commits")
        }
    }
}

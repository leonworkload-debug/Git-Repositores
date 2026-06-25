//
//  Repository.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

struct Repository {
    let id: Int
    let name: String
    let fullName: String
    let description: String?
    let ownerName: String
    let starsCount: Int
    let forksCount: Int
    let language: String?
    var lastCommit: Commit?
    var commitFetchFailed: Bool = false
}

//
//  RepositoryDTO.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import Foundation

struct RepositoryDTO: Decodable {
    let id: Int
    let name: String
    let fullName: String
    let description: String?
    let owner: OwnerDTO
    let stargazersCount: Int
    let forksCount: Int
    let language: String?
}

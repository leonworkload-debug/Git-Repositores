//
//  CommitDetailDTO.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

struct CommitDetailDTO: Decodable {
    let message: String
    let author: CommitAuthorDTO
}

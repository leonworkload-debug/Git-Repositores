//
//  CommitDTO.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

struct CommitDTO: Decodable {
    let sha: String
    let commit: CommitDetailDTO
}

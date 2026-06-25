//
//  CommitAuthorDTO.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

import Foundation

struct CommitAuthorDTO: Decodable {
    let name: String
    let date: Date
}

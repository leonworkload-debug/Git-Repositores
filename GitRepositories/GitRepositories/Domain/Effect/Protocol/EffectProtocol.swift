//
//  EffectProtocol.swift
//  GitRepositories
//
//  Created by Leon Horváth on 2026. 02. 20..
//

public protocol EffectProtocol<Params, EffectResult> {

    associatedtype EffectResult
    associatedtype Params

    func execute(params: Params) async -> Result<EffectResult, Error>
}

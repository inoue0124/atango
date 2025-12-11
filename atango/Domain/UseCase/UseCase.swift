//
//  UseCase.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

protocol UseCase {
    associatedtype Input
    associatedtype Output
    func execute(_ input: Input) async throws -> Output
}

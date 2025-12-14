//
//  DeleteWordUseCase.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/14.
//

struct DeleteWordUseCaseInput: Codable {
    let id: String
}
protocol DeleteWordUseCase: UseCase where Input == DeleteWordUseCaseInput, Output == Void {}


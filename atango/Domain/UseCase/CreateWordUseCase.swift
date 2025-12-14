//
//  CreateWordUseCase.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/14.
//

struct CreateWordUseCaseInput: Codable {
    let text: String
    let language: Language
    let meanings: [Meaning]
    let pronunciation: String?
}
protocol CreateWordUseCase: UseCase where Input == CreateWordUseCaseInput, Output == Void {}


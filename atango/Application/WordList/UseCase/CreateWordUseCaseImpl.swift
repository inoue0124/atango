//
//  CreateWordUseCaseImpl.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/14.
//

import Foundation

struct CreateWordUseCaseImpl: CreateWordUseCase {
    let wordRepository: WordRepository
    
    func execute(_ input: CreateWordUseCaseInput) async throws -> () {
        let word = Word(
            id: UUID().uuidString,
            text: input.text,
            language: input.language,
            meanings: input.meanings,
            pronunciation: input.pronunciation
        )
        try await wordRepository.save(item: word)
    }
}

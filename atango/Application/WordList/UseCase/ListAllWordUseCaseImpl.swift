//
//  ListAllWordUseCaseImpl.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

struct ListAllWordUseCaseImpl: ListAllWordUseCase {
    let wordRepository: WordRepository
    
    func execute(_ input: Void) async throws -> [Word] {
        try await wordRepository.list()
    }
}


//
//  DeleteWordUseCaseImpl.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/14.
//

import Foundation

struct DeleteWordUseCaseImpl: DeleteWordUseCase {
    let wordRepository: WordRepository
    
    func execute(_ input: DeleteWordUseCaseInput) async throws -> () {
        try await wordRepository.delete(id: input.id)
    }
}

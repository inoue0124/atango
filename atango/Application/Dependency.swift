//
//  Dependency.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

import ComposableArchitecture

// MARK: - Dependency Keys

struct WordRepositoryKey: DependencyKey {
    static let liveValue: WordRepository = LocalWordRepository()
}

struct ListAllWordUseCaseKey: DependencyKey {
    static let liveValue: any ListAllWordUseCase = ListAllWordUseCaseImpl(
        wordRepository: DependencyValues.live.wordRepository
    )
}

// MARK: - Dependency Values Extension

extension DependencyValues {
    var wordRepository: WordRepository {
        get { self[WordRepositoryKey.self] }
        set { self[WordRepositoryKey.self] = newValue }
    }

    var listAllWordUseCase: any ListAllWordUseCase {
        get { self[ListAllWordUseCaseKey.self] }
        set { self[ListAllWordUseCaseKey.self] = newValue }
    }
}

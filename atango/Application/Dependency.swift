//
//  Dependency.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

import ComposableArchitecture
// MARK: - LocalDataStore

struct LocalDataStoreKey: DependencyKey {
    static var liveValue: LocalDataStore<WordRecord> {
        fatalError("LocalDataStore must be injected")
    }
}

extension DependencyValues {
    var localDataStore: LocalDataStore<WordRecord> {
        get { self[LocalDataStoreKey.self] }
        set { self[LocalDataStoreKey.self] = newValue }
    }
}

// MARK: - WordRepository

struct WordRepositoryKey: DependencyKey {
    static var liveValue: WordRepository {
        fatalError("WordRepository must be injected")
    }
}

extension DependencyValues {
    var wordRepository: WordRepository {
        get { self[WordRepositoryKey.self] }
        set { self[WordRepositoryKey.self] = newValue }
    }
}

// MARK: - UseCases

struct ListAllWordUseCaseKey: DependencyKey {
    static var liveValue: any ListAllWordUseCase {
        fatalError("ListAllWordUseCase must be injected")
    }
}

struct CreateWordUseCaseKey: DependencyKey {
    static var liveValue: any CreateWordUseCase {
        fatalError("CreateWordUseCase must be injected")
    }
}

struct DeleteWordUseCaseKey: DependencyKey {
    static var liveValue: any DeleteWordUseCase {
        fatalError("DeleteWordUseCase must be injected")
    }
}

extension DependencyValues {
    var listAllWordUseCase: any ListAllWordUseCase {
        get { self[ListAllWordUseCaseKey.self] }
        set { self[ListAllWordUseCaseKey.self] = newValue }
    }

    var createWordUseCase: any CreateWordUseCase {
        get { self[CreateWordUseCaseKey.self] }
        set { self[CreateWordUseCaseKey.self] = newValue }
    }
    
    var deleteWordUseCase: any DeleteWordUseCase {
        get { self[DeleteWordUseCaseKey.self] }
        set { self[DeleteWordUseCaseKey.self] = newValue }
    }
}

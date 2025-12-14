//
//  atangoApp.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

import SwiftUI
import SwiftData
import ComposableArchitecture

@main
struct AtangoApp: App {
    let container: ModelContainer
    
    init() {
        container = try! ModelContainer(
            for: Schema([WordRecord.self])
        )
    }
    
    var body: some Scene {
        WindowGroup {
            let store = Store(
                initialState: WordList.State()
            ) {
                WordList()
                    ._printChanges()
            } withDependencies: {
                let context = container.mainContext
                
                $0.localDataStore = LocalDataStore<WordRecord>(context: context)
                $0.wordRepository = LocalWordRepository(localDataStore: $0.localDataStore)
                $0.listAllWordUseCase = ListAllWordUseCaseImpl(wordRepository: $0.wordRepository)
                $0.createWordUseCase = CreateWordUseCaseImpl(wordRepository: $0.wordRepository)
                $0.deleteWordUseCase = DeleteWordUseCaseImpl(wordRepository: $0.wordRepository)
            }
            
            WordListView(store: store)
        }
    }
}

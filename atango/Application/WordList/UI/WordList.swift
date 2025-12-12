//
//  WordList.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

import ComposableArchitecture
import Foundation

@Reducer
struct WordList {
    @ObservableState
    struct State: Equatable {
        var words: [Word] = []
        var errorMessage: String? = nil
    }
    
    enum Action: BindableAction, Sendable {
        case binding(BindingAction<State>)
        case onAppear
        case addButtonTapped
        case wordsLoaded([Word])
        case wordLoadFailed(String)
    }
    
    @Dependency(\.listAllWordUseCase) var listAllWordUseCase
    
    var body: some Reducer<State, Action> {
        BindingReducer()
        Reduce { state, action in
            switch action {
            case .binding:
                return .none
                
            case .onAppear:
                return .run { send in
                    let words = try await self.listAllWordUseCase.execute(())
                    await send(.wordsLoaded(words))
                }

            case .addButtonTapped:
                let word = Word.mock()
                state.words.append(word)
                return .none
                
            case .wordsLoaded(let words):
                state.words = words
                return .none
            
            case .wordLoadFailed(let message):
                state.errorMessage = message
                return .none
                
            }
        }
    }
}

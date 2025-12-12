//
//  WordListView.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

import SwiftUI
import ComposableArchitecture

struct WordListView: View {
    let store: StoreOf<WordList>

    var body: some View {
        VStack {
            List {
                ForEach(store.words, id: \.id) { word in
                    Text(word.text)
                }
            }
            Button("Add") {
                store.send(.addButtonTapped)
            }
        }
        .onAppear {
            store.send(.onAppear)
        }
    }
}

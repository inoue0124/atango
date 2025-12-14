//
//  WordListView.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

import ComposableArchitecture
import SwiftUI

struct WordListView: View {
    let store: StoreOf<WordList>

    var body: some View {
        VStack {
            List {
                ForEach(store.words, id: \.id) { word in
                    Text(word.text)
                        .swipeActions(edge: .trailing) {
                            Button {
                                store.send(.deleteWordButtonTapped(id: word.id))
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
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

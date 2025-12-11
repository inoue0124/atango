//
//  WordListView.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

import SwiftUI

struct WordListView: View {
    let vm: WordListViewModel

    var body: some View {
        VStack {
            List {
                ForEach(vm.wordList) { word in
                    Text(word.text)
                }
            }
            Button("Add") {
                vm.addWord(Word.mock())
            }
        }
    }
}

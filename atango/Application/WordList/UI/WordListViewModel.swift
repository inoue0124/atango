//
//  WordListViewModel.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

import SwiftUI

@Observable
final class WordListViewModel {
    var wordList: [Word]
    
    init(wordList: [Word] = []) {
        self.wordList = wordList
    }
    
    func addWord(_ word: Word) {
        self.wordList.append(word)
    }
    
    func deleteWord(_ word: Word) {
        self.wordList.removeAll { $0.id == word.id }
    }
}

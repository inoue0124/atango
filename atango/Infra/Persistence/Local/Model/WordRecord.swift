//
//  WordRecord.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/14.
//

import SwiftData

@Model
class WordRecord: StringIdentifiable {
    init(
        id: String,
        text: String,
        language: Language,
        meanings: [Meaning],
        pronunciation: String? = nil
    ) {
        self.id = id
        self.text = text
        self.language = language
        self.meanings = meanings
        self.pronunciation = pronunciation
    }

    var id: String
    var text: String
    var language: Language
    var meanings: [Meaning]
    var pronunciation: String?
}

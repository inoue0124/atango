//
//  WordRecordMapper.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/14.
//

enum WordRecordMapper {
    static func map(from word: Word) -> WordRecord {
        .init(
            id: word.id,
            text: word.text,
            language: word.language,
            meanings: word.meanings,
            pronunciation: word.pronunciation
        )
    }
    
    static func map(from wordRecord: WordRecord) -> Word {
        .init(
            id: wordRecord.id,
            text: wordRecord.text,
            language: wordRecord.language,
            meanings: wordRecord.meanings,
            pronunciation: wordRecord.pronunciation
        )
    }
}

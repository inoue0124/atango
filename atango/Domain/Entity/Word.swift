//
//  Word.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

struct Word: Codable, Identifiable, Equatable {
    let id: String
    let text: String
    let language: Language
    let meanings: [Meaning]
    let pronunciation: String?
}

enum Language: String, Codable, Equatable {
    case english = "en"
    case chinese = "zh"
    case spanish = "es"
    case french = "fr"
    case german = "de"
    case korean = "ko"
    case arabic = "ar"
    case portuguese = "pt"
    case russian = "ru"
}

struct Meaning: Codable, Equatable {
    let text: String
    let partOfSpeech: PartOfSpeech
    let examples: [Example]

    enum PartOfSpeech: String, Codable, Equatable {
        case noun
        case verb
        case adjective
        case adverb
        case pronoun
        case conjunction
        case interjection
        case preposition
        case classifier
        case particle
        case other
    }
}

struct Example: Codable, Equatable {
    let text: String
    let translation: String
}

extension Word {
    static func mock(
        id: String = "test-id",
        text: String = "run",
        language: Language = .english,
        meanings: [Meaning] = [
            Meaning(
                text: "走る",
                partOfSpeech: .verb,
                examples: [
                    Example(text: "I run every morning.", translation: "私は毎朝走ります。")
                ]
            )
        ],
        pronunciation: String? = "rʌn"
    ) -> Word {
        Word(
            id: id, text: text, language: language, meanings: meanings, pronunciation: pronunciation
        )
    }
}

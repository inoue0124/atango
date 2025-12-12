//
//  LocalWordRepository.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/12.
//

struct LocalWordRepository: WordRepository {
    // TODO: Implement real fetcher
    func list() async throws -> [Word] {
        return [
            .mock(id: "1", text: "hello", language: .english),
            .mock(id: "2", text: "world", language: .english),
            .mock(id: "3", text: "こんにちは", language: .chinese)
        ]
    }
}

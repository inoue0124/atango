//
//  WordRepository.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

protocol WordRepository {
    func save(item: Word) async throws -> Void
    func list() async throws -> [Word]
    func delete(id: String) async throws -> Void
}


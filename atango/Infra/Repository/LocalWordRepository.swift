//
//  LocalWordRepository.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/12.
//

import SwiftData
import Foundation

struct LocalWordRepository: WordRepository {
    let localDataStore: LocalDataStore<WordRecord>
    
    func save(item: Word) async throws {
        let wordRecord = WordRecordMapper.map(from: item)
        do {
            try localDataStore.save(wordRecord)
        } catch {
            throw AppError.localDBError
        }
    }
    
    func list() async throws -> [Word] {
        var words = FetchDescriptor<WordRecord>(
            sortBy: [
                .init(\.id)
            ]
        )
        words.fetchLimit = 50
        words.includePendingChanges = true
        
        do {
            let wordRecords = try localDataStore.fetchAll(descriptor: words)
            return wordRecords.map { WordRecordMapper.map(from: $0) }
        } catch {
            throw AppError.localDBError
        }
    }
    
    func delete(id: String) async throws {
        do {
            if let wordRecord = try localDataStore.findById(id) {
                try localDataStore.delete(wordRecord)
            }
        } catch {
            throw AppError.localDBError
        }
    }
}

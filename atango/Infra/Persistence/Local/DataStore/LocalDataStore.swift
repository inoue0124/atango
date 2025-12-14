//
//  LocalDataStore.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/14.
//

import SwiftData
import Foundation

struct LocalDataStore<T> where T: PersistentModel & StringIdentifiable {
    let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }
    
    func save(_ model: T) throws {
        context.insert(model)
        try context.save()
    }
    
    func fetchAll(descriptor: FetchDescriptor<T>) throws -> [T] {
        try context.fetch(descriptor)
    }
    
    func findById(_ id: String) throws -> T? {
        let descriptor = FetchDescriptor<T>(
            predicate: #Predicate<T> { $0.id == id }
        )
        return try context.fetch(descriptor).first
    }
    
    func delete(_ model: T) throws {
        context.delete(model)
        try context.save()
    }
}

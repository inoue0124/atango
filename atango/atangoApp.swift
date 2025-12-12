//
//  atangoApp.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

import SwiftUI
import ComposableArchitecture

@main
struct atangoApp: App {
    static let store = Store(initialState: WordList.State()) {
        WordList()
            ._printChanges()
    }

    var body: some Scene {
        WindowGroup {
            WordListView(store: Self.store)
        }
    }
}

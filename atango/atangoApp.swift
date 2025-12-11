//
//  atangoApp.swift
//  atango
//
//  Created by 井上 雄介 on 2025/12/11.
//

import SwiftUI

@main
struct atangoApp: App {
    var body: some Scene {
        WindowGroup {
            WordListView(vm: WordListViewModel())
        }
    }
}

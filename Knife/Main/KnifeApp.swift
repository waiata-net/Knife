//
//  KnifeApp.swift
//  Knife
//
//  Created by Neal Watkins on 27/03/2026.
//

import SwiftUI

@main
struct KnifeApp: App {
    var body: some Scene {
        DocumentGroup(newDocument: KnifeDoc()) { file in
            MainView()
                .environment(file.document.knife)
        }
    }
}

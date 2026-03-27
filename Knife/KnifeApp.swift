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
        DocumentGroup(newDocument: KnifeDocument()) { file in
            ContentView(document: file.$document)
        }
    }
}

//
//  KnifeDoc.swift
//  Knife
//
//  Created by Neal Watkins on 27/03/2026.
//

import SwiftUI
import UniformTypeIdentifiers

struct KnifeDoc: FileDocument {
    
    var knife: Knife

    init(file: File = File(Knife.playURL)) {
        self.knife = Knife(file: file)
    }

    static let readableContentTypes = [
        UTType(importedAs: "com.example.plain-text")
    ]

    init(configuration: ReadConfiguration) throws {
        guard let data = configuration.file.regularFileContents,
              let blender = try? JSONDecoder().decode(Knife.self, from: data)
        else {
            throw CocoaError(.fileReadCorruptFile)
        }
        self.knife = blender
    }
    
    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        let data = try JSONEncoder().encode(knife)
        return .init(regularFileWithContents: data)
    }
}

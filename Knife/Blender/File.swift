//
//  File.swift
//  Knife
//
//  Created by Neal Watkins on 28/03/2026.
//

import Foundation

class File: Codable {
    
    var path: String = ""
    
    init(_ path: String? = nil) {
        self.path = path ?? ""
    }
    
    init(_ url: URL) {
        self.path = url.path()
    }
    
    var url: URL? {
        URL(string: path)
    }
    
    var exists: Bool {
        FileManager.default.fileExists(atPath: path)
    }
}

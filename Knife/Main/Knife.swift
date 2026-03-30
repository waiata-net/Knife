//
//  Blender.swift
//  Knife
//
//  Created by Neal Watkins on 27/03/2026.
//

import Foundation
import UniformTypeIdentifiers

@Observable
class Knife: nonisolated Codable {
    
    // MARK: - Coding
    var blend = Blend()
    var redos = [Redo]()
    
    init(file: File) {
        self.blend = Blend(file: file)
    }
    
    
    // MARK: - Scripting
    
   
    
    /// python script
    var script: String {
        Blend.Python.redo
    }
    
}

extension UTType {
    
    static var blend = UTType("org.blenderfoundation.blender.file")!
    
}

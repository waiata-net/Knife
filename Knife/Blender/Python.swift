//
//  Python.swift
//  Knife
//
//  Created by Neal Watkins on 27/03/2026.
//

import Foundation

extension Blend {
    
    struct Python {
        
        static func py(source: String) -> String {
            guard let url = Bundle.main.url(forResource: source, withExtension: "py"),
                  let script =  try? String(contentsOf: url, encoding: .utf8)
            else { return "" }
            return script
        }
        
        static let redo = py(source: "redo")
        static let scenes = py(source: "scenes")
        
    }
}

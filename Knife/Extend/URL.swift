//
//  URL.swift
//  Knife
//
//  Created by Neal Watkins on 27/03/2026.
//

import Foundation

import Foundation
import UniformTypeIdentifiers

extension URL {
    
    var uttype: UTType? {
        try? resourceValues(forKeys: [.contentTypeKey]).contentType
    }
    
}

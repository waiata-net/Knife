//
//  Dummy.swift
//  Knife
//
//  Created by Neal Watkins on 27/03/2026.
//

import Foundation

extension Knife {
    
    static let playURL = URL(fileURLWithPath: "play.blend", relativeTo: .desktopDirectory)
    
    static func dummy() -> Knife {
        Knife(file: File(playURL))
    }
}

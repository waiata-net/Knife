//
//  Blend.swift
//  Knife
//
//  Created by Neal Watkins on 28/03/2026.
//

import Foundation

@Observable
class Blend: Codable {
    
    var file: File {
        didSet {
            Task { try await read() }
        }
    }
    
    var scenes = [Scene]()
    
    init(file: File = File()) {
        self.file = file
        Task { try await read() }
    }
    
    func read() async throws {
        let outs = try await shell(Python.scenes)
        scenes = outs.map { Scene(name: $0) }
    }
    
    func shell(_ script: String) async throws -> [String] {
        let shell = Shell(Blend.url, command(script))
        let outs = try await shell.all()
        return outs
    }
    
    /// command to be sent to Shell
    func command(_ script: String) -> String {
        Blend.background + " '" + file.path + "' --python-expr " + "'\(script)'"
    }
    
    // MARK: - Constants
    
    static var app = "/Applications/Blender.app/Contents/MacOS/Blender"
    static var url = URL(fileURLWithPath: app)
    static var background = " -b "
    
    
}

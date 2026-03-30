//
//  Shell.swift
//  Knife
//
//  Created by Neal Watkins on 27/03/2026.
//

import Combine
import Foundation
import SwiftUI

@Observable
class Shell {

    var execute: URL = Shell.zsh
    var command: String = ""
    let process = Process()
    let outPipe = Pipe()
    let bugPipe = Pipe()
    var output = [String]()
    var error: Error? = nil

    init( _ command: String? = nil) {
        self.command = command ?? ""
        clear()
    }
    
    init(_ execute: URL? = nil, _ command: String? = nil) {
        self.execute = execute ?? Shell.zsh
        self.command = command ?? ""
        clear()
    }

    func run(_ command: String? = nil) throws {
        clear()
        if let command { self.command = command }
        if self.command.isEmpty { return }
        process.arguments = ["-c", self.command]
        outPipe.fileHandleForReading.readabilityHandler = self.out
        bugPipe.fileHandleForReading.readabilityHandler = self.bug
        process.terminationHandler = { [weak self] _ in self?.die() }
        try process.run()
    }

    func stop() {
        process.interrupt()
    }

    /// run process to completion
    func all() async throws -> [String] {
        try run()

        // Wait for the process to complete
        return try await withCheckedThrowingContinuation { continuation in
            process.terminationHandler = { [weak self] _ in
                guard let self = self else { return }
                Task { @MainActor in
                    self.die()

                    // Check for errors
                    if let error = self.error {
                        continuation.resume(throwing: error)
                    } else {
                        continuation.resume(returning: self.output)
                    }
                }
            }

            // Handle case where process might fail to start
            if !process.isRunning && process.terminationReason != .exit {
                continuation.resume(
                    throwing: NSError(
                        domain: "ShellScriptError",
                        code: -1,
                        userInfo: [
                            NSLocalizedDescriptionKey: "Process failed to start"
                        ]
                    )
                )
            }
        }
    }

    func clear() {
        error = nil
        output.removeAll()
        process.standardOutput = outPipe
        process.standardError = bugPipe
        process.executableURL = execute
    }

    func out(_ handle: FileHandle) {
        let data = handle.availableData
        if let out = String(data: data, encoding: .utf8)?.trimmingCharacters(
            in: .whitespacesAndNewlines
        ) {
            Task {
                self.output.append(out)
            }
        }
    }

    func bug(_ handle: FileHandle) {
        let data = handle.availableData
        if let string = String(data: data, encoding: .utf8)?.trimmingCharacters(
            in: .whitespacesAndNewlines
        ) {
            DispatchQueue.main.async { [weak self] in
                self?.error = NSError(
                    domain: "ShellScriptError",
                    code: -1,
                    userInfo: [NSLocalizedDescriptionKey: string]
                )
            }
        }
    }

    func die() {
        outPipe.fileHandleForReading.readabilityHandler = nil
        bugPipe.fileHandleForReading.readabilityHandler = nil
    }

    var lastOutput: String {
        output.last ?? ""
    }
    
    static let zsh = URL(fileURLWithPath: "/bin/zsh")

}

#Preview {
    ShellView()
}

import Playgrounds

#Playground {
    do {
        let output = try await Shell("whoami").all()
        print("User: \(output)")
        
        let diskOutput = try await Shell("df -h").all()
        print("Disk space: \(diskOutput)")
    } catch {
        print("Error: \(error)")
    }
}

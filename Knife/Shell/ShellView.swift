//
//  ShellView.swift
//  Knife
//
//  Created by Neal Watkins on 28/03/2026.
//

import SwiftUI

struct ShellView: View {
    
    @Bindable var shell = Shell("ping -c 3 192.168.20.107")
    
    var body: some View {
        Form {
            Section {
                TextField("command:", text: $shell.command)
                    .onSubmit {
                        try? shell.run()
                    }
                
            }
            Section {
                List(shell.output, id: \.self) {
                    Text($0)
                }
            }
        }
        .formStyle(.grouped)
        .toolbar {
            if shell.process.isRunning {
                Button("stop", systemImage: "stop") {
                    shell.stop()
                }
            } else {
                Button("go", systemImage: "play") {
                    try? shell.run()
                }
            }
            Button("run", systemImage: "arrowtriangle.forward.square") {
                Task {
                    let out = try await shell.all()
                    print(out)
                }
            }
            .disabled(shell.process.isRunning)
            Button("clear", systemImage: "trash") {
                shell.clear()
            }
        }
    }
}

#Preview {
    ShellView()
}

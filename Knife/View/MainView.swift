//
//  ContentView.swift
//  Knife
//
//  Created by Neal Watkins on 27/03/2026.
//

import SwiftUI

struct MainView: View {
    
    @Environment(Knife.self) var knife
    @State var scene: Blend.Scene?
    
    var body: some View {
        
        @Bindable var knife = knife
        
        Form {
            Section("Blender File") {
                FilePick(file: $knife.blend.file)
            }
            ScenePick(blend: knife.blend, scene: $scene)
        }
        .formStyle(.grouped)
        .padding()
    }
}

#Preview {
    MainView()
        .environment(Knife.dummy())
}

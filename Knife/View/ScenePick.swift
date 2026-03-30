//
//  ScenePick.swift
//  Knife
//
//  Created by Neal Watkins on 28/03/2026.
//

import SwiftUI

struct ScenePick: View {
    
    let blend: Blend
    @Binding var scene: Blend.Scene?
    
    var body: some View {
        Text(scene?.name ?? "").font(.title)
        Picker("Scene", systemImage: "movieclapper", selection: $scene) {
            ForEach(blend.scenes, id: \.name) {
                Text($0.name).tag($0)
            }
        }
    }
}

#Preview {
    @Previewable @State var scene: Blend.Scene? = Blend.Scene(name: "Poo")
    @Previewable @State var knife = Knife.dummy()
    ScenePick(blend: knife.blend, scene: $scene)
}

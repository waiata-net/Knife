//
//  FilePick.swift
//  Knife
//
//  Created by Neal Watkins on 27/03/2026.
//

import SwiftUI
import UniformTypeIdentifiers

struct FilePick: View {
    
    @Binding var file: File
    let label = ""
    @State var browsing = false
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: file.exists ? "checkmark.circle.fill" : "questionmark.circle")
            TextField(label, text: $file.path)
            Button("Browse…", systemImage: "ellipsis.viewfinder") {
                browsing.toggle()
            }
            .labelStyle(.iconOnly)
        }
        .fileImporter(isPresented: $browsing, allowedContentTypes: [.blend]) { result in
            switch result {
            case .failure(let error) :
                print(error.localizedDescription)
            case .success(let url) :
                file = File(url)
            }
        }
    }
    
    
}

#Preview {
    @Previewable @State var file = File(Knife.playURL)
    FilePick(file: $file)
}

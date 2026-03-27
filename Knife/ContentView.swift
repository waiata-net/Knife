//
//  ContentView.swift
//  Knife
//
//  Created by Neal Watkins on 27/03/2026.
//

import SwiftUI

struct ContentView: View {
    @Binding var document: KnifeDocument

    var body: some View {
        TextEditor(text: $document.text)
    }
}

#Preview {
    ContentView(document: .constant(KnifeDocument()))
}

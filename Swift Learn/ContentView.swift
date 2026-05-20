//
//  ContentView.swift
//  Swift Learn
//
//  Created by David Martens on 20.05.26.
//

import SwiftUI

struct ContentView: View {
    
  @ObservedObject var viewModel =
        ViewModel()
    
    var body: some View {
        List {
            ForEach(viewModel.topics, id: \.self) {topic in Text(topic.title)}
        }
    }
}

#Preview {
    ContentView()
}

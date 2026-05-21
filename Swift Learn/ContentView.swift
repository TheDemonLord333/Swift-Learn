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
        
        NavigationStack{
        
        List {
            ForEach(viewModel.topics, id: \.self) {topic in NavigationLink(topic.title, destination: DetailView(topic: topic))
            }
        }
        .navigationTitle("Swift Lernen")
    }
  }
}

#Preview {
    ContentView()
}

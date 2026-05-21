//
//  ViewModel.swift
//  Swift Learn
//
//  Created by David Martens on 20.05.26.
//

import Foundation
import Combine

class ViewModel: ObservableObject {
    
    let topics: [Topic]
    
    init(){
        guard let url = Bundle.main.url(forResource: "data", withExtension: "json") else {
            topics = []
            return
        }
        
        do{
            let data = try Data(contentsOf: url)
            topics = try JSONDecoder().decode([Topic].self, from: data)
        } catch {
            print("Fehleer beim Laden des Inhalts: \(error)")
            topics = []
        }
    }
}

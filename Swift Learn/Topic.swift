//
//  Topic.swift
//  Swift Learn
//
//  Created by David Martens on 20.05.26.
//

import Foundation

struct Topic: Decodable, Hashable {
    
    let title: String
    let explanation: String
    let codeSnippet: String
}

//
//  Card.swift
//  MatchGame
//
//  Created by Ricky Bryce on 3/4/26.
//

import Foundation

struct Card: Identifiable, Equatable {
    let id: UUID
    let content: String
    var isFaceUp: Bool
    var isMatched: Bool

    init(content: String) {
        self.id = UUID()
        self.content = content
        self.isFaceUp = false
        self.isMatched = false
    }

    static func == (lhs: Card, rhs: Card) -> Bool {
        return lhs.id == rhs.id
    }
}

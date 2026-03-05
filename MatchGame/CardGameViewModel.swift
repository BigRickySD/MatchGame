//
//  CardGameViewModel.swift
//  MatchGame
//
//  Created by Ricky Bryce on 3/4/26.
//

import SwiftUI
import Combine

@MainActor
final class CardGameViewModel: ObservableObject {
    @Published var cards: [Card]
    @Published var score: Int
    @Published var moves: Int
    @Published var gameOver: Bool

    private var firstSelectedID: UUID?

    init() {
        self.cards = []
        self.score = 0
        self.moves = 0
        self.gameOver = false
        self.firstSelectedID = nil
        startNewGame()
    }

    func startNewGame() {
        let emojis: [String] = ["🏋🏻‍♂️","🏂","🏌🏻‍♂️","🥋","🏒","🥅"]
        var temp: [String] = []
        var i = 0
        while i < emojis.count {
            temp.append(emojis[i])
            temp.append(emojis[i])
            i += 1
        }

        var newCards: [Card] = []
        var j = 0
        while j < temp.count {
            newCards.append(Card(content: temp[j]))
            j += 1
        }

        self.cards = newCards
        self.score = 0
        self.moves = 0
        self.gameOver = false
        self.firstSelectedID = nil
        shuffleCards()
    }

    func shuffleCards() {
        var temp: [Card] = cards
        temp.shuffle()
        cards = temp
    }

    func selectCard(_ card: Card) {
        var idx = 0
        var found = -1
        while idx < cards.count {
            if cards[idx].id == card.id {
                found = idx
                break
            }
            idx += 1
        }
        if found == -1 { return }

        if cards[found].isMatched { return }
        if cards[found].isFaceUp { return }

        if firstSelectedID == nil {
            var k = 0
            while k < cards.count {
                if cards[k].isMatched == false {
                    cards[k].isFaceUp = false
                }
                k += 1
            }

            firstSelectedID = cards[found].id
            cards[found].isFaceUp = true
            return
        }

        var firstIdx = 0
        var firstFound = -1
        while firstIdx < cards.count {
            if cards[firstIdx].id == firstSelectedID {
                firstFound = firstIdx
                break
            }
            firstIdx += 1
        }

        moves += 1
        cards[found].isFaceUp = true

        if firstFound != -1 {
            if cards[found].content == cards[firstFound].content {
                cards[found].isMatched = true
                cards[firstFound].isMatched = true
                score += 2

                var allMatched = true
                var t = 0
                while t < cards.count {
                    if cards[t].isMatched == false {
                        allMatched = false
                        break
                    }
                    t += 1
                }
                if allMatched {
                    gameOver = true
                }

                firstSelectedID = nil
                return
            }
        }

        if score > 0 {
            score -= 1
        }

        let a = cards[found].id
        let b = firstSelectedID
        firstSelectedID = nil

        Task { @MainActor in
            try? await Task.sleep(nanoseconds: 650_000_000)

            var x = 0
            while x < cards.count {
                if cards[x].id == a && cards[x].isMatched == false {
                    cards[x].isFaceUp = false
                }
                x += 1
            }

            if b != nil {
                var y = 0
                while y < cards.count {
                    if cards[y].id == b && cards[y].isMatched == false {
                        cards[y].isFaceUp = false
                    }
                    y += 1
                }
            }
        }
    }
}


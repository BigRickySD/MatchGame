//
//  CardView.swift
//  MatchGame
//
//  Created by Ricky Bryce on 3/4/26.
//

import SwiftUI

struct CardView: View {
    @ObservedObject var gameViewModel: CardGameViewModel
    @Binding var card: Card

    var body: some View {
        ZStack {
            back
                .opacity(showBack ? 1 : 0)

            front
                .opacity(showBack ? 0 : 1)
                .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
        }
        .rotation3DEffect(.degrees(showBack ? 0 : 180), axis: (x: 0, y: 1, z: 0))
        .animation(.easeInOut(duration: 0.4), value: showBack)
        .shadow(radius: 4)
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.4)) {
                gameViewModel.selectCard(card)
            }
        }
    }

    private var showBack: Bool {
        if card.isMatched { return false }
        if card.isFaceUp { return false }
        return true
    }

    private var front: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.blue.opacity(0.25), lineWidth: 2)
                )

            Text(card.content)
                .font(.system(size: 44))
        }
    }

    private var back: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.blue.opacity(0.95))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.white.opacity(0.30), lineWidth: 1.5)
                )

            StripeOverlay()
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .opacity(0.25)
        }
    }
}

struct StripeOverlay: View {
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            ZStack {
                ForEach(0..<16, id: \.self) { i in
                    let x = (w / 16.0) * CGFloat(i)
                    Path { p in
                        p.move(to: CGPoint(x: x, y: 0))
                        p.addLine(to: CGPoint(x: x, y: h))
                    }
                    .stroke(Color.white, lineWidth: 1)
                }
            }
        }
    }
}

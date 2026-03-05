//
//  ContentView.swift
//  MatchGame
//
//  Created by Ricky Bryce on 3/4/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var gameViewModel = CardGameViewModel()
    @State private var deviceOrientation = UIDevice.current.orientation

    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.blue.opacity(0.12)
                    .ignoresSafeArea()

                if isLandscape(geo.size) {
                    HStack(spacing: 12) {
                        landscapeGrid(geo.size)
                        ControlPanel(gameViewModel: gameViewModel)
                            .frame(maxWidth: 320)
                    }
                    .padding()
                } else {
                    VStack(spacing: 12) {
                        portraitGrid(geo.size)
                        ControlPanel(gameViewModel: gameViewModel)
                        Spacer()
                    }
                    .padding(.top, 110)
                }
            }
            .onAppear {
                deviceOrientation = UIDevice.current.orientation
            }
            .onReceive(NotificationCenter.default.publisher(for: UIDevice.orientationDidChangeNotification)) { _ in
                withAnimation(.spring()) {
                    deviceOrientation = UIDevice.current.orientation
                }
            }
        }
    }

    private func portraitGrid(_ size: CGSize) -> some View {
        let spacing: CGFloat = 18
        let padding: CGFloat = 26

        let totalWidth = size.width
        let usable = totalWidth - (padding * 2) - (spacing * 3)
        let cardWidth = usable / 4
        let cardHeight = cardWidth * 1.45

        let cols: [GridItem] = [
            GridItem(.fixed(cardWidth), spacing: spacing),
            GridItem(.fixed(cardWidth), spacing: spacing),
            GridItem(.fixed(cardWidth), spacing: spacing),
            GridItem(.fixed(cardWidth), spacing: spacing)
        ]

        return LazyVGrid(columns: cols, spacing: spacing) {
            ForEach(gameViewModel.cards) { c in
                CardView(gameViewModel: gameViewModel,
                         card: binding(for: c))
                    .frame(width: cardWidth, height: cardHeight)
            }
        }
        .padding(.horizontal, padding)
    }

    private func landscapeGrid(_ size: CGSize) -> some View {
        let spacing: CGFloat = 18
        let padding: CGFloat = 20

        let cols: [GridItem] = [
            GridItem(.adaptive(minimum: 100), spacing: spacing)
        ]

        return ScrollView {
            LazyVGrid(columns: cols, spacing: spacing) {
                ForEach(gameViewModel.cards.indices, id: \.self) { i in
                    CardView(gameViewModel: gameViewModel, card: $gameViewModel.cards[i])
                        .aspectRatio(2.0/3.0, contentMode: .fit)
                }
            }
            .padding(.horizontal, padding)
            .padding(.vertical, 20)
        }
    }
    
    private func binding(for card: Card) -> Binding<Card> {
        let idx = gameViewModel.cards.firstIndex(of: card) ?? 0
        return $gameViewModel.cards[idx]
    }

    private func isLandscape(_ size: CGSize) -> Bool {
        if deviceOrientation.isValidInterfaceOrientation {
            return deviceOrientation.isLandscape
        }
        return size.width > size.height
    }
}

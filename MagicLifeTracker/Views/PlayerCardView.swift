//
//  PlayerCardView.swift
//  MagicLifeTracker
//
//  Displays individual player information and controls
//

import SwiftUI

struct PlayerCardView: View {
    @ObservedObject var gameState: GameState
    let player: Player
    @State private var showingCommanderDamage = false
    @State private var showingRandomSelector = false
    @State private var selectedRandomPlayer: Player?
    @State private var showRandomResult = false

    var body: some View {
        VStack(spacing: 12) {
            // Player name
            Text(player.name)
                .font(.headline)
                .foregroundColor(player.color.textColor)

            // Life total - large and prominent
            HStack {
                Button(action: {
                    gameState.updateLife(for: player.id, change: -1)
                }) {
                    Image(systemName: "minus.circle.fill")
                        .font(.system(size: 32))
                        .foregroundColor(player.color.textColor.opacity(0.8))
                }
                .frame(width: 50, height: 50)

                Text("\(player.life)")
                    .font(.system(size: 56, weight: .bold))
                    .foregroundColor(player.color.textColor)
                    .frame(minWidth: 100)

                Button(action: {
                    gameState.updateLife(for: player.id, change: 1)
                }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 32))
                        .foregroundColor(player.color.textColor.opacity(0.8))
                }
                .frame(width: 50, height: 50)
            }

            // Quick increment buttons
            HStack(spacing: 16) {
                Button("-5") {
                    gameState.updateLife(for: player.id, change: -5)
                }
                .buttonStyle(QuickButtonStyle(color: player.color.textColor))

                Button("+5") {
                    gameState.updateLife(for: player.id, change: 5)
                }
                .buttonStyle(QuickButtonStyle(color: player.color.textColor))
            }

            // Commander damage summary
            if !player.commanderDamage.isEmpty {
                CommanderDamageSummary(player: player, gameState: gameState)
            }

            // Action buttons
            HStack(spacing: 12) {
                Button(action: {
                    showingCommanderDamage = true
                }) {
                    Label("⚔️", systemImage: "")
                        .font(.title2)
                }
                .buttonStyle(ActionButtonStyle(color: player.color.textColor))

                Button(action: {
                    if let randomPlayer = gameState.selectRandomPlayer(excluding: player.id) {
                        selectedRandomPlayer = randomPlayer
                        showRandomResult = true
                    }
                }) {
                    Label("🎲", systemImage: "")
                        .font(.title2)
                }
                .buttonStyle(ActionButtonStyle(color: player.color.textColor))
            }
        }
        .padding()
        .background(player.color.colorValue)
        .cornerRadius(16)
        .shadow(radius: 4)
        .sheet(isPresented: $showingCommanderDamage) {
            CommanderDamageView(gameState: gameState, player: player)
        }
        .alert("Random Player", isPresented: $showRandomResult) {
            Button("OK") { }
        } message: {
            if let randomPlayer = selectedRandomPlayer {
                Text("Selected: \(randomPlayer.name)")
            }
        }
    }
}

struct CommanderDamageSummary: View {
    let player: Player
    @ObservedObject var gameState: GameState

    var body: some View {
        VStack(spacing: 4) {
            ForEach(Array(player.commanderDamage.keys), id: \.self) { opponentId in
                if let damage = player.commanderDamage[opponentId],
                   damage > 0,
                   let opponent = gameState.players.first(where: { $0.id == opponentId }) {
                    HStack {
                        Text("⚔️ from \(opponent.name):")
                            .font(.caption)
                        Text("\(damage)")
                            .font(.caption)
                            .fontWeight(.bold)
                        if damage >= 21 {
                            Text("💀")
                                .font(.caption)
                        }
                    }
                    .foregroundColor(player.color.textColor)
                }
            }
        }
    }
}

struct QuickButtonStyle: ButtonStyle {
    let color: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.title3)
            .fontWeight(.semibold)
            .frame(width: 60, height: 36)
            .background(color.opacity(configuration.isPressed ? 0.5 : 0.3))
            .foregroundColor(color)
            .cornerRadius(8)
    }
}

struct ActionButtonStyle: ButtonStyle {
    let color: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(width: 50, height: 44)
            .background(color.opacity(configuration.isPressed ? 0.5 : 0.3))
            .foregroundColor(color)
            .cornerRadius(10)
    }
}

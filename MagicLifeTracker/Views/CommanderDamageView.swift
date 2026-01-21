//
//  CommanderDamageView.swift
//  MagicLifeTracker
//
//  View for tracking commander damage from each opponent
//

import SwiftUI

struct CommanderDamageView: View {
    @ObservedObject var gameState: GameState
    let player: Player
    @Environment(\.dismiss) var dismiss

    var opponents: [Player] {
        gameState.players.filter { $0.id != player.id }
    }

    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Commander Damage to \(player.name)")) {
                    ForEach(opponents) { opponent in
                        CommanderDamageRow(
                            gameState: gameState,
                            playerId: player.id,
                            opponent: opponent
                        )
                    }
                }

                Section {
                    Text("Commander damage is combat damage dealt to a player by their opponents' commanders. A player loses if they take 21 or more commander damage from a single commander.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Commander Damage")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct CommanderDamageRow: View {
    @ObservedObject var gameState: GameState
    let playerId: UUID
    let opponent: Player

    var currentDamage: Int {
        if let player = gameState.players.first(where: { $0.id == playerId }) {
            return player.commanderDamage[opponent.id] ?? 0
        }
        return 0
    }

    var body: some View {
        HStack {
            Circle()
                .fill(opponent.color.colorValue)
                .frame(width: 12, height: 12)

            Text(opponent.name)
                .font(.body)

            Spacer()

            // Damage controls
            Button(action: {
                gameState.updateCommanderDamage(for: playerId, from: opponent.id, change: -1)
            }) {
                Image(systemName: "minus.circle.fill")
                    .font(.title2)
                    .foregroundColor(.red)
            }
            .buttonStyle(BorderlessButtonStyle())

            Text("\(currentDamage)")
                .font(.title2)
                .fontWeight(.bold)
                .frame(minWidth: 40)
                .foregroundColor(currentDamage >= 21 ? .red : .primary)

            Button(action: {
                gameState.updateCommanderDamage(for: playerId, from: opponent.id, change: 1)
            }) {
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
                    .foregroundColor(.green)
            }
            .buttonStyle(BorderlessButtonStyle())

            if currentDamage >= 21 {
                Text("💀")
                    .font(.title2)
            }
        }
        .padding(.vertical, 4)
    }
}

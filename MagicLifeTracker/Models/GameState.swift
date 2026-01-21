//
//  GameState.swift
//  MagicLifeTracker
//
//  Manages the overall game state and all players
//

import Foundation
import SwiftUI

class GameState: ObservableObject {
    @Published var players: [Player]
    @Published var showingDiceRoller = false
    @Published var showingPlayerSelector = false
    @Published var selectedPlayerId: UUID?

    init() {
        // Initialize with default colors for quick start
        let defaultColors: [PlayerColor] = [.red, .blue, .green, .white, .black, .multicolor]
        self.players = (0..<4).map { index in
            Player(
                name: "Player \(index + 1)",
                color: defaultColors[index % defaultColors.count]
            )
        }
    }

    func addPlayer() {
        guard players.count < 6 else { return }
        let unusedColors = PlayerColor.allCases.filter { color in
            !players.contains { $0.color == color }
        }
        let color = unusedColors.first ?? .multicolor
        let newPlayer = Player(
            name: "Player \(players.count + 1)",
            color: color
        )
        players.append(newPlayer)
    }

    func removePlayer(at index: Int) {
        guard players.count > 2 else { return } // Minimum 2 players
        let playerId = players[index].id
        players.remove(at: index)

        // Remove commander damage references to removed player
        for i in 0..<players.count {
            players[i].commanderDamage.removeValue(forKey: playerId)
        }
    }

    func updateLife(for playerId: UUID, change: Int) {
        if let index = players.firstIndex(where: { $0.id == playerId }) {
            players[index].life += change
        }
    }

    func updateCommanderDamage(for playerId: UUID, from opponentId: UUID, change: Int) {
        if let index = players.firstIndex(where: { $0.id == playerId }) {
            let currentDamage = players[index].commanderDamage[opponentId] ?? 0
            let newDamage = max(0, currentDamage + change)
            players[index].commanderDamage[opponentId] = newDamage
        }
    }

    func resetGame() {
        for i in 0..<players.count {
            players[i].reset()
        }
    }

    func selectRandomPlayer(excluding playerId: UUID) -> Player? {
        let availablePlayers = players.filter { $0.id != playerId }
        return availablePlayers.randomElement()
    }
}

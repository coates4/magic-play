//
//  Player.swift
//  MagicLifeTracker
//
//  Data model for a Magic: The Gathering player
//

import Foundation
import SwiftUI

struct Player: Identifiable, Codable {
    let id: UUID
    var name: String
    var life: Int
    var commanderDamage: [UUID: Int] // Maps opponent ID to damage received
    var color: PlayerColor

    init(id: UUID = UUID(), name: String, life: Int = 40, color: PlayerColor) {
        self.id = id
        self.name = name
        self.life = life
        self.commanderDamage = [:]
        self.color = color
    }

    mutating func reset() {
        life = 40
        commanderDamage = [:]
    }
}

enum PlayerColor: String, Codable, CaseIterable {
    case red = "Red"
    case blue = "Blue"
    case green = "Green"
    case white = "White"
    case black = "Black"
    case multicolor = "Multicolor"

    var colorValue: Color {
        switch self {
        case .red: return .red
        case .blue: return .blue
        case .green: return .green
        case .white: return Color(white: 0.95)
        case .black: return Color(white: 0.2)
        case .multicolor: return .purple
        }
    }

    var textColor: Color {
        switch self {
        case .white: return .black
        default: return .white
        }
    }
}

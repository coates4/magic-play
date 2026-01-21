//
//  DiceRollerView.swift
//  MagicLifeTracker
//
//  Dice rolling functionality for d6, d20, and d100
//

import SwiftUI

struct DiceRollerView: View {
    @Environment(\.dismiss) var dismiss
    @State private var currentRoll: Int = 0
    @State private var diceType: DiceType = .d20
    @State private var isRolling = false

    enum DiceType: String, CaseIterable {
        case d6 = "d6"
        case d20 = "d20"
        case d100 = "d100"

        var maxValue: Int {
            switch self {
            case .d6: return 6
            case .d20: return 20
            case .d100: return 100
            }
        }

        var icon: String {
            switch self {
            case .d6: return "⚅"
            case .d20: return "🎲"
            case .d100: return "💯"
            }
        }
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                // Dice type selector
                Picker("Dice Type", selection: $diceType) {
                    ForEach(DiceType.allCases, id: \.self) { type in
                        Text(type.rawValue).tag(type)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()

                // Display current roll
                VStack(spacing: 16) {
                    Text(diceType.icon)
                        .font(.system(size: 80))
                        .rotationEffect(.degrees(isRolling ? 360 : 0))
                        .animation(.easeInOut(duration: 0.5), value: isRolling)

                    if currentRoll > 0 {
                        Text("\(currentRoll)")
                            .font(.system(size: 100, weight: .bold))
                            .foregroundColor(.primary)
                            .transition(.scale)
                    } else {
                        Text("Roll the dice!")
                            .font(.title2)
                            .foregroundColor(.secondary)
                    }
                }
                .frame(maxHeight: .infinity)

                // Roll button
                Button(action: rollDice) {
                    Text("Roll \(diceType.rawValue)")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 60)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [.blue, .purple]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(16)
                }
                .padding()
                .disabled(isRolling)
            }
            .navigationTitle("Dice Roller")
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

    private func rollDice() {
        isRolling = true

        // Animate the roll
        withAnimation {
            currentRoll = Int.random(in: 1...diceType.maxValue)
        }

        // Reset animation state
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            isRolling = false
        }
    }
}

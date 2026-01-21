//
//  ContentView.swift
//  MagicLifeTracker
//
//  Main view of the Magic Life Tracker app
//

import SwiftUI

struct ContentView: View {
    @StateObject private var gameState = GameState()
    @State private var showingDiceRoller = false
    @State private var showingResetAlert = false

    var body: some View {
        NavigationView {
            ZStack {
                // Background
                Color(UIColor.systemGroupedBackground)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 16) {
                        // Player grid
                        LazyVGrid(columns: gridColumns, spacing: 16) {
                            ForEach(gameState.players) { player in
                                PlayerCardView(gameState: gameState, player: player)
                            }
                        }
                        .padding()

                        // Add/Remove player buttons
                        HStack(spacing: 16) {
                            if gameState.players.count < 6 {
                                Button(action: {
                                    gameState.addPlayer()
                                }) {
                                    Label("Add Player", systemImage: "person.badge.plus")
                                        .font(.headline)
                                        .foregroundColor(.white)
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 50)
                                        .background(Color.green)
                                        .cornerRadius(12)
                                }
                            }

                            if gameState.players.count > 2 {
                                Button(action: {
                                    gameState.removePlayer(at: gameState.players.count - 1)
                                }) {
                                    Label("Remove Player", systemImage: "person.badge.minus")
                                        .font(.headline)
                                        .foregroundColor(.white)
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 50)
                                        .background(Color.red)
                                        .cornerRadius(12)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }

                // Floating action buttons
                VStack {
                    Spacer()

                    HStack(spacing: 16) {
                        // Dice roller button
                        Button(action: {
                            showingDiceRoller = true
                        }) {
                            Image(systemName: "die.face.5.fill")
                                .font(.title)
                                .foregroundColor(.white)
                                .frame(width: 60, height: 60)
                                .background(
                                    LinearGradient(
                                        gradient: Gradient(colors: [.blue, .purple]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .cornerRadius(30)
                                .shadow(radius: 4)
                        }

                        Spacer()

                        // Reset button
                        Button(action: {
                            showingResetAlert = true
                        }) {
                            Image(systemName: "arrow.clockwise.circle.fill")
                                .font(.title)
                                .foregroundColor(.white)
                                .frame(width: 60, height: 60)
                                .background(
                                    LinearGradient(
                                        gradient: Gradient(colors: [.orange, .red]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .cornerRadius(30)
                                .shadow(radius: 4)
                        }
                    }
                    .padding(.horizontal, 32)
                    .padding(.bottom, 32)
                }
            }
            .navigationTitle("MTG Life Tracker")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showingDiceRoller) {
                DiceRollerView()
            }
            .alert("Reset Game", isPresented: $showingResetAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Reset", role: .destructive) {
                    gameState.resetGame()
                }
            } message: {
                Text("Are you sure you want to reset all life totals and commander damage?")
            }
        }
    }

    private var gridColumns: [GridItem] {
        let count = gameState.players.count
        if count <= 2 {
            return [GridItem(.flexible())]
        } else if count <= 4 {
            return [GridItem(.flexible()), GridItem(.flexible())]
        } else {
            return [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

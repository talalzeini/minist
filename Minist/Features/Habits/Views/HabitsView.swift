//
// HabitsView.swift
// Minist
//
// Created by Tech With Talal on 4/6/25.
//

import SwiftUI

struct HabitsView: View {
    
    @ObservedObject var habitsViewModel: HabitsViewModel
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    @State private var showAddHabit = false

    var body: some View {
        NavigationView {
            ZStack {
                if habitsViewModel.habits.isEmpty {
                    EmptyStateView(message: "No habits created")
                } else {
                    HabitsListView(habits: habitsViewModel.habits, habitsViewModel: habitsViewModel)
                }
                
                AddItemButton(showingAddSheet: $showAddHabit)
            }
            .navigationBarTitle("Habits", displayMode: .inline)
            .navigationBarItems(
                leading: Button(action: {
                    isDarkMode.toggle()
                }) {
                    Image(systemName: isDarkMode ? "circle.lefthalf.filled" : "circle.lefthalf.filled.inverse")
                        .foregroundStyle(isDarkMode ? .white : .black)
                }
            )
            .sheet(isPresented: $showAddHabit) {
                AddHabitSheetView(
                    newHabitTitle: $habitsViewModel.newHabitTitle,
                    addHabitAction: { habitsViewModel.addHabit() }
                )
            }
        }
    }
}

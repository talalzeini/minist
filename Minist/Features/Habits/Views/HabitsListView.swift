//
// HabitsListView.swift
// Minist
//
// Created by Tech With Talal on 4/6/25.
//

import SwiftUI

struct HabitsListView: View {
    let habits: [Habit]
    @ObservedObject var habitsViewModel: HabitsViewModel
    
    var body: some View {
        List {
            ForEach(habits.reversed()) { habit in
                HabitRowView(habit: habit, habitsViewModel: habitsViewModel)
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets(top: 5, leading: 16, bottom: 5, trailing: 16))
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive) {
                            habitsViewModel.deleteHabit(habit)
                        } label: {
                            Label("", systemImage: "trash")
                        }
                    }
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }
}

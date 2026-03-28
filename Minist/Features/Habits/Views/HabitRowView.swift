//
// HabitRowView.swift
// Minist
//
// Created by Tech With Talal on 4/6/25.
//

import SwiftUI

struct HabitRowView: View {
    let habit: Habit
    @ObservedObject var habitsViewModel: HabitsViewModel

    private var isCheckedInToday: Bool {
        guard let last = habit.lastCheckedIn else { return false }
        return Calendar.current.isDate(last, inSameDayAs: Date())
    }

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 3) {
                Text(habit.title)
                    .font(.body)
                    .fontWeight(.medium)
                Text("Started \(DateFormatter.customDateFormatter.string(from: habit.dateStarted))")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            if habit.streak > 0 {
                Text("\(habit.streak)d")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(habitsViewModel.backgroundColor(for: habit.streak))
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }

            Image(systemName: isCheckedInToday ? "checkmark.circle.fill" : "circle")
                .font(.system(size: 22))
                .foregroundColor(.primary)
                .padding(.leading, 4)
                .onTapGesture {
                    withAnimation {
                        habitsViewModel.toggleCheckIn(for: habit)
                    }
                }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .contentShape(RoundedRectangle(cornerRadius: 12))
    }
}

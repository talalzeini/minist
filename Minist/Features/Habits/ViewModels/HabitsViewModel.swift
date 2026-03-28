//
//  HabitsViewModel.swift
//  Minist
//
//  Created by Talal El Zeini on 9/1/24.
//

import SwiftUI

class HabitsViewModel: ObservableObject {
    
    @Published var habits: [Habit] = []
    
    @Published var newHabitTitle: String = ""
    private let userDefaults = UserDefaults.standard
    private let habitsKey: String
    
    init(habitsKey: String) {
        self.habitsKey = habitsKey
        loadHabits()
        
    }
    
    func addHabit() {
        guard !newHabitTitle.isEmpty else { return }
        let newHabit = Habit(title: newHabitTitle, dateStarted: Date.now)
        habits.append(newHabit)
        newHabitTitle = ""
        saveHabits()
    }
    
    func deleteHabit(_ habit: Habit) {
        if let index = habits.firstIndex(where: { $0.id == habit.id }) {
            habits.remove(at: index)
            saveHabits()
        }
    }

    /// Toggles today's check-in. Checking in continues or starts the streak.
    /// Tapping again on the same day undoes the check-in.
    func toggleCheckIn(for habit: Habit) {
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else { return }
        var updated = habits[index]
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        if let last = updated.lastCheckedIn, calendar.isDate(last, inSameDayAs: today) {
            // Already checked in today — undo it
            updated.streak = max(0, updated.streak - 1)
            updated.lastCheckedIn = updated.streak > 0
                ? calendar.date(byAdding: .day, value: -1, to: today)
                : nil
        } else {
            // Check in today
            let yesterday = calendar.date(byAdding: .day, value: -1, to: today)
            if let last = updated.lastCheckedIn, let yesterday,
               calendar.isDate(last, inSameDayAs: yesterday) {
                updated.streak += 1   // continue streak
            } else {
                updated.streak = 1    // start fresh (gap in check-ins)
            }
            updated.lastCheckedIn = today
        }

        habits[index] = updated
        saveHabits()
    }

    func saveHabits() {
        do {
            let data = try JSONEncoder().encode(habits)
            userDefaults.set(data, forKey: habitsKey)
        } catch {
            print("Failed to save habits: \(error)")
        }
    }
    
    func loadHabits() {
        if let data = userDefaults.data(forKey: habitsKey) {
            do {
                habits = try JSONDecoder().decode([Habit].self, from: data)
            } catch {
                print("Failed to load habits: \(error)")
            }
        }
    }
    
    func backgroundColor(for streak: Int) -> Color {
        switch streak {
        case 0...3:  return .red
        case 4...7:  return .orange
        case 8...14: return .yellow
        case 15...:  return .green
        default:     return .gray
        }
    }
}

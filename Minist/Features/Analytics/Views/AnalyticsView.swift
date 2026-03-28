//
//  AnalyticsView.swift
//  Minist
//
//  Created by Talal El Zeini on 4/6/25.
//

import SwiftUI

struct AnalyticsView: View {
    @ObservedObject var viewModel: ToDoListViewModel
    @ObservedObject var habitsViewModel: HabitsViewModel

    private let calendar = Calendar.current

    // MARK: - Task stats

    var totalCompleted: Int {
        viewModel.tasks.filter { $0.isCompleted }.count
    }

    var totalTasks: Int { viewModel.tasks.count }

    var completionRate: Int {
        guard totalTasks > 0 else { return 0 }
        return Int((Double(totalCompleted) / Double(totalTasks)) * 100)
    }

    var completedToday: Int {
        viewModel.tasks.filter {
            $0.isCompleted && calendar.isDateInToday($0.dateCompleted ?? .distantPast)
        }.count
    }

    var createdToday: Int {
        viewModel.tasks.filter { calendar.isDateInToday($0.dateCreated) }.count
    }

    var completedThisWeek: Int {
        viewModel.tasks.filter {
            $0.isCompleted &&
            calendar.isDate($0.dateCompleted ?? .distantPast, equalTo: Date(), toGranularity: .weekOfYear)
        }.count
    }

    var createdThisWeek: Int {
        viewModel.tasks.filter {
            calendar.isDate($0.dateCreated, equalTo: Date(), toGranularity: .weekOfYear)
        }.count
    }

    var currentStreak: Int {
        var streak = 0
        var checkDate = calendar.startOfDay(for: Date())
        while true {
            let hasCompletion = viewModel.tasks.contains {
                guard let completed = $0.dateCompleted else { return false }
                return calendar.isDate(completed, inSameDayAs: checkDate)
            }
            guard hasCompletion else { break }
            streak += 1
            checkDate = calendar.date(byAdding: .day, value: -1, to: checkDate) ?? checkDate
        }
        return streak
    }

    var last7Days: [DayData] {
        let fmt = DateFormatter()
        fmt.dateFormat = "EEE"
        return (0..<7).reversed().compactMap { offset -> DayData? in
            guard let date = calendar.date(byAdding: .day, value: -offset, to: Date()) else { return nil }
            let completed = viewModel.tasks.filter {
                $0.isCompleted && calendar.isDate($0.dateCompleted ?? .distantPast, inSameDayAs: date)
            }.count
            return DayData(label: fmt.string(from: date), completed: completed, isToday: calendar.isDateInToday(date))
        }
    }

    // MARK: - Body

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 14) {
                    AnalyticsSummaryCard(
                        totalCompleted: totalCompleted,
                        completionRate: completionRate,
                        currentStreak: currentStreak
                    )
                    HStack(spacing: 14) {
                        AnalyticsPeriodCard(title: "Today", completed: completedToday, total: createdToday)
                        AnalyticsPeriodCard(title: "This Week", completed: completedThisWeek, total: createdThisWeek)
                    }
                    AnalyticsWeeklyChartCard(last7Days: last7Days)
                    if !habitsViewModel.habits.isEmpty {
                        AnalyticsHabitsCard(habitsViewModel: habitsViewModel)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
            .navigationBarTitle("Analytics", displayMode: .inline)
        }
    }
}

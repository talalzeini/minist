//
//  AnalyticsHabitsCard.swift
//  Minist
//
//  Created by Talal El Zeini on 3/28/26.
//

import SwiftUI

struct AnalyticsHabitsCard: View {
    @ObservedObject var habitsViewModel: HabitsViewModel

    private func tier(for streak: Int) -> Int {
        if streak >= 30 { return 2 }
        if streak >= 7  { return 1 }
        return 0
    }

    private var averageHabitStreak: Int {
        guard !habitsViewModel.habits.isEmpty else { return 0 }
        let total = habitsViewModel.habits.reduce(0) { $0 + $1.streak }
        return total / habitsViewModel.habits.count
    }

    private var totalMilestonesReached: Int {
        habitsViewModel.habits.reduce(0) { count, habit in
            count + [7, 30, 100].filter { habit.streak >= $0 }.count
        }
    }

    private var tierCounts: (starting: Int, building: Int, strong: Int) {
        let habits = habitsViewModel.habits
        return (
            starting: habits.filter { tier(for: $0.streak) == 0 }.count,
            building: habits.filter { tier(for: $0.streak) == 1 }.count,
            strong:   habits.filter { tier(for: $0.streak) == 2 }.count
        )
    }

    var body: some View {
        let sorted = habitsViewModel.habits.sorted { $0.streak > $1.streak }
        let maxStreak = max(sorted.map { $0.streak }.max() ?? 1, 1)
        let tiers = tierCounts

        return VStack(alignment: .leading, spacing: 0) {

            // ── Header ──────────────────────────────────────────────────
            VStack(alignment: .leading, spacing: 14) {
                Text("HABITS")
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .kerning(1.5)

                HStack(spacing: 0) {
                    habitStat(value: "\(habitsViewModel.habits.count)", label: "active")
                    Divider().frame(height: 28).padding(.horizontal, 16)
                    habitStat(value: "\(averageHabitStreak)d", label: "avg streak")
                    Divider().frame(height: 28).padding(.horizontal, 16)
                    habitStat(value: "\(totalMilestonesReached)", label: "milestones")
                }

                if habitsViewModel.habits.count > 0 {
                    VStack(alignment: .leading, spacing: 6) {
                        GeometryReader { geo in
                            HStack(spacing: 2) {
                                let total = Double(habitsViewModel.habits.count)
                                if tiers.starting > 0 {
                                    RoundedRectangle(cornerRadius: 3)
                                        .fill(Color.red.opacity(0.7))
                                        .frame(width: geo.size.width * CGFloat(tiers.starting) / CGFloat(total))
                                }
                                if tiers.building > 0 {
                                    RoundedRectangle(cornerRadius: 3)
                                        .fill(Color.orange.opacity(0.7))
                                        .frame(width: geo.size.width * CGFloat(tiers.building) / CGFloat(total))
                                }
                                if tiers.strong > 0 {
                                    RoundedRectangle(cornerRadius: 3)
                                        .fill(Color.green.opacity(0.8))
                                        .frame(width: geo.size.width * CGFloat(tiers.strong) / CGFloat(total))
                                }
                            }
                        }
                        .frame(height: 7)

                        HStack(spacing: 12) {
                            if tiers.starting > 0 { tierLegend(color: .red.opacity(0.7), label: "Starting (<7d)") }
                            if tiers.building > 0 { tierLegend(color: .orange.opacity(0.7), label: "Building (7–29d)") }
                            if tiers.strong  > 0 { tierLegend(color: .green.opacity(0.8), label: "Strong (30d+)") }
                        }
                    }
                }
            }
            .padding(16)

            Divider()

            // ── Per-habit rows ──────────────────────────────────────────
            VStack(spacing: 16) {
                ForEach(sorted) { habit in
                    let streak = habit.streak
                    let color  = habitsViewModel.backgroundColor(for: streak)
                    VStack(spacing: 8) {
                        HStack {
                            Text(habit.title)
                                .font(.subheadline)
                                .fontWeight(.medium)
                            Spacer()
                            Text("\(streak) day\(streak == 1 ? "" : "s")")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(color)
                        }

                        HStack(spacing: 6) {
                            ForEach([7, 30, 100], id: \.self) { milestone in
                                milestoneBadge(label: "\(milestone)d", reached: streak >= milestone)
                            }
                            Spacer()
                        }

                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule().fill(Color.primary.opacity(0.08)).frame(height: 5)
                                Capsule()
                                    .fill(color)
                                    .frame(
                                        width: max(5, geo.size.width * CGFloat(streak) / CGFloat(maxStreak)),
                                        height: 5
                                    )
                            }
                        }
                        .frame(height: 5)
                    }
                }
            }
            .padding(16)
        }
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }

    // MARK: - Helpers

    private func habitStat(value: String, label: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value)
                .font(.system(size: 20, weight: .bold, design: .rounded))
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func tierLegend(color: Color, label: String) -> some View {
        HStack(spacing: 4) {
            Circle().fill(color).frame(width: 7, height: 7)
            Text(label).font(.caption2).foregroundColor(.secondary)
        }
    }

    private func milestoneBadge(label: String, reached: Bool) -> some View {
        Text(label)
            .font(.caption2)
            .fontWeight(.semibold)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(reached ? Color.primary.opacity(0.12) : Color.clear)
            .foregroundColor(reached ? .primary : Color.primary.opacity(0.25))
            .overlay(Capsule().stroke(reached ? Color.clear : Color.primary.opacity(0.2), lineWidth: 1))
            .clipShape(Capsule())
    }
}

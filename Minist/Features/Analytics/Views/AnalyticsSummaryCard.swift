//
//  AnalyticsSummaryCard.swift
//  Minist
//
//  Created by Talal El Zeini on 3/28/26.
//

import SwiftUI

struct AnalyticsSummaryCard: View {
    let totalCompleted: Int
    let completionRate: Int
    let currentStreak: Int

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                Text("ALL TIME")
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .kerning(1.5)
                Text("\(totalCompleted)")
                    .font(.system(size: 60, weight: .bold, design: .rounded))
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                Text("tasks completed")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer(minLength: 16)

            VStack(alignment: .trailing, spacing: 20) {
                VStack(alignment: .trailing, spacing: 2) {
                    Text("\(completionRate)%")
                        .font(.system(size: 26, weight: .bold, design: .rounded))
                    Text("completion rate")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                VStack(alignment: .trailing, spacing: 2) {
                    HStack(spacing: 4) {
                        Text("\(currentStreak)")
                            .font(.system(size: 26, weight: .bold, design: .rounded))
                        Text(currentStreak > 0 ? "🔥" : "–")
                            .font(.title3)
                    }
                    Text("day streak")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

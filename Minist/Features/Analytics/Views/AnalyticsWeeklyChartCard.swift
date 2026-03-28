//
//  AnalyticsWeeklyChartCard.swift
//  Minist
//
//  Created by Talal El Zeini on 3/28/26.
//

import SwiftUI
import Charts

struct AnalyticsWeeklyChartCard: View {
    let last7Days: [DayData]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("LAST 7 DAYS")
                .font(.caption2)
                .foregroundColor(.secondary)
                .kerning(1.5)

            let hasData = last7Days.contains { $0.completed > 0 }

            if !hasData {
                Text("No completions in the last 7 days")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .frame(height: 100)
            } else {
                let maxVal = max(last7Days.map(\.completed).max() ?? 1, 1)
                Chart(last7Days) { day in
                    BarMark(
                        x: .value("Day", day.label),
                        y: .value("Completed", day.completed)
                    )
                    .foregroundStyle(day.isToday ? Color.primary : Color.primary.opacity(0.25))
                    .cornerRadius(6)
                }
                .chartYScale(domain: 0...(maxVal + 1))
                .chartYAxis(.hidden)
                .chartXAxis {
                    AxisMarks { value in
                        AxisValueLabel {
                            if let label = value.as(String.self) {
                                Text(label).font(.caption2)
                            }
                        }
                    }
                }
                .frame(height: 140)
            }
        }
        .padding(16)
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

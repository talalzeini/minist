//
//  AnalyticsPeriodCard.swift
//  Minist
//
//  Created by Talal El Zeini on 3/28/26.
//

import SwiftUI

struct AnalyticsPeriodCard: View {
    let title: String
    let completed: Int
    let total: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title.uppercased())
                .font(.caption2)
                .foregroundColor(.secondary)
                .kerning(1.5)

            HStack(alignment: .lastTextBaseline, spacing: 3) {
                Text("\(completed)")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                if total > 0 {
                    Text("/ \(total)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }

            Text("completed")
                .font(.caption)
                .foregroundColor(.secondary)

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.primary.opacity(0.1)).frame(height: 5)
                    Capsule()
                        .fill(Color.primary)
                        .frame(
                            width: total > 0
                                ? max(5, geo.size.width * CGFloat(min(completed, total)) / CGFloat(total))
                                : 0,
                            height: 5
                        )
                }
            }
            .frame(height: 5)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

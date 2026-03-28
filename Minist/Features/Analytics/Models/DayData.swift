//
//  DayData.swift
//  Minist
//
//  Created by Talal El Zeini on 3/28/26.
//

import SwiftUI

struct DayData: Identifiable {
    let id = UUID()
    let label: String
    let completed: Int
    let isToday: Bool
}

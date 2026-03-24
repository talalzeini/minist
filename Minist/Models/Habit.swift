//
//  Task.swift
//  Minist
//
//  Created by Talal El Zeini on 9/1/24.
//

import Foundation

struct Habit: Hashable, Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var title: String
    var dateStarted: Date
    var streak: Int
    var lastCheckedIn: Date?

    init(title: String, dateStarted: Date) {
        self.title = title
        self.dateStarted = dateStarted
        self.streak = 0
        self.lastCheckedIn = nil
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id             = try  c.decode(UUID.self,   forKey: .id)
        title          = try  c.decode(String.self, forKey: .title)
        dateStarted    = try  c.decode(Date.self,   forKey: .dateStarted)
        streak         = (try? c.decode(Int.self,   forKey: .streak)) ?? 0
        lastCheckedIn  = try? c.decode(Date.self,   forKey: .lastCheckedIn)
    }
}

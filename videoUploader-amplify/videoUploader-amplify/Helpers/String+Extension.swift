//
//  DateFormatter.swift
//  videoUploader-amplify
//
//  Created by Alexander Jackson on 10/18/25.
//

import Foundation

extension String {
    func formattedISODate() -> String {
        let normalized: String
        
        if self.hasSuffix("Z") {
            normalized = self
        } else {
            normalized = self + "Z"
        }
        
        let formatter = ISO8601DateFormatter()
        formatter.timeZone = .init(secondsFromGMT: 0)  // assume UTC if missing
        formatter.formatOptions = [
            .withFullDate,
            .withFullTime,
            .withDashSeparatorInDate,
            .withColonSeparatorInTime,
            // ⚠️ NO `.withTimeZone` — allows missing 'Z'
        ]

        guard let date = formatter.date(from: normalized) else {
            return "Invalid date"
        }

        return date.formatted(
            .dateTime
                .year(.defaultDigits)
                .month(.abbreviated)
                .day(.twoDigits)
                .hour(.twoDigits(amPM: .abbreviated))
                .minute(.twoDigits)
        )
    }
}

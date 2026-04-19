//
//  DateFormatter.swift
//  XrecPrototype
//
//  Created by Majirefy on 2025/1/3.
//

import Foundation

extension DateFormatter {
    func veryShortWeekdaySymbol(for date: Date) -> String {
        let formatter = DateFormatter()
        let locale = Locale(identifier: Locale.preferredLanguages.first ?? "en_US")
        formatter.locale = locale
        let weekday = Calendar.autoupdatingCurrent.component(.weekday, from: date)
        guard weekday > 0 && weekday <= formatter.veryShortWeekdaySymbols.count else {
            return "?"
        }
        return formatter.veryShortWeekdaySymbols[weekday - 1]
    }
    
    func dayNumber(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d"
        formatter.locale = Locale.current
        return formatter.string(from: date)
    }
    
    /// Returns a formatted string with day and month (e.g., "Jan 1")
    func dayMonth(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        formatter.locale = Locale.current
        return formatter.string(from: date)
    }
    
    /// Returns a formatted string with full date (e.g., "January 1, 2024")
    func longDate(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .none
        formatter.locale = Locale.current
        return formatter.string(from: date)
    }
}

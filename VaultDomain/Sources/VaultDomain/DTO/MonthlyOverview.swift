//
//  MonthlyOverview.swift
//  VaultDomain
//
//  Created by Miguel Solans on 20/11/2026.
//

import Foundation

public struct MonthlyOverview: Identifiable {
    
    public let month: YearMonth
    
    public let amount: Decimal
    
    public let isEmpty: Bool

    public var id: YearMonth { month }
    
    public init(
        month: YearMonth,
        amount: Decimal,
        isEmpty: Bool
    ) {
        self.month = month
        self.amount = amount
        self.isEmpty = isEmpty
    }
}

public extension YearMonth {
    
    func formatted(
        locale: Locale = .autoupdatingCurrent
    ) -> String {
        let components = DateComponents(
            year: year,
            month: month
        )

        var calendar = Calendar.autoupdatingCurrent
        calendar.locale = locale

        guard let date = calendar.date(from: components) else {
            return ""
        }

        return date.formatted(
            .dateTime
                .month(.wide)
                .locale(locale)
        )
    }
}

public struct YearMonth: Hashable, Comparable {
    
    public let year: Int
    
    public let month: Int

    public init(year: Int, month: Int) {
        self.year = year
        self.month = month
    }

    public static func < (lhs: Self, rhs: Self) -> Bool {
        if lhs.year != rhs.year {
            return lhs.year < rhs.year
        }

        return lhs.month < rhs.month
    }
}

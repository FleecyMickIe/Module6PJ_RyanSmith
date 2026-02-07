//
//  CurrencyLogic.swift
//  CurrencyConverter
//
//  Created by Ryan Smith on 2/6/26.
//

import Foundation

enum Currency: String {
    case eur = "EUR"
    case gbp = "GBP"
    case jpy = "JPY"
    case bzd = "BZD"
}

struct CurrencyLogic {
    // Fixed rates
    // 1 USD -> X currency
    private let rates: [Currency: Double] = [
        .eur: 0.85,
        .gbp: 0.73,
        .jpy: 157.0,
        .bzd: 2.0
    ]

    func convert(usd: Int, selected: [Currency]) -> [Currency: String] {
        var out: [Currency: String] = [:]

        for c in selected {
            guard let rate = rates[c] else { continue }
            let value = Double(usd) * rate

            //jpy shown without decimals
            if c == .jpy {
                out[c] = String(format: "%.0f", value)
            } else {
                out[c] = String(format: "%.2f", value)
            }
        }
        return out
    }
}

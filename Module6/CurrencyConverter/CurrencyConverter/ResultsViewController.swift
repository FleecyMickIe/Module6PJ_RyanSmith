//
//  ResultsViewController.swift
//  CurrencyConverter
//
//  Created by Ryan Smith on 2/6/26.
//

import UIKit

final class ResultsViewController: UIViewController {

    var usdAmount: Int = 0
    var results: [Currency: String] = [:]

    @IBOutlet weak var usdLabel: UILabel!
    @IBOutlet weak var eurLabel: UILabel!
    @IBOutlet weak var gbpLabel: UILabel!
    @IBOutlet weak var jpyLabel: UILabel!
    @IBOutlet weak var bzdLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()

        usdLabel.text = "USD: \(usdAmount)"
        eurLabel.text = format(.eur)
        gbpLabel.text = format(.gbp)
        jpyLabel.text = format(.jpy)
        bzdLabel.text = format(.bzd)
    }

    private func format(_ currency: Currency) -> String {
        if let v = results[currency] {
            return "\(currency.rawValue): \(v)"
        } else {
            return "\(currency.rawValue): —"
        }
    }

    @IBAction func backPressed(_ sender: UIButton) {
        dismiss(animated: true)
    }
}

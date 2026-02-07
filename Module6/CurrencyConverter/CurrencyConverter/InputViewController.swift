//
//  InputViewController.swift
//  CurrencyConverter
//
//  Created by Ryan Smith on 2/6/26.
//

import UIKit

final class InputViewController: UIViewController {

    @IBOutlet weak var usdTextField: UITextField!
    @IBOutlet weak var errorLabel: UILabel!

    @IBOutlet weak var eurSwitch: UISwitch!
    @IBOutlet weak var gbpSwitch: UISwitch!
    @IBOutlet weak var jpySwitch: UISwitch!
    @IBOutlet weak var bzdSwitch: UISwitch!

    private let logic = CurrencyLogic()

    private var usdAmount: Int = 0
    private var results: [Currency: String] = [:]

    override func viewDidLoad() {
        super.viewDidLoad()
        errorLabel.text = ""
        usdTextField.keyboardType = .numberPad
    }

    @IBAction func convertPressed(_ sender: UIButton) {
        errorLabel.text = ""

        // Validate: int only
        guard let raw = usdTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              !raw.isEmpty,
              let amount = Int(raw) else {
            errorLabel.text = "Invalid input. Enter a whole number (e.g., 25)."
            return
        }

        
        guard amount > 0 else {
            errorLabel.text = "Enter a USD amount greater than 0."
            return
        }

        
        var selected: [Currency] = []
        if eurSwitch.isOn { selected.append(.eur) }
        if gbpSwitch.isOn { selected.append(.gbp) }
        if jpySwitch.isOn { selected.append(.jpy) }
        if bzdSwitch.isOn { selected.append(.bzd) }

        guard !selected.isEmpty else {
            errorLabel.text = "Select at least one currency."
            return
        }

        usdAmount = amount
        results = logic.convert(usd: amount, selected: selected)

        performSegue(withIdentifier: "toResults", sender: self)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "toResults",
              let dest = segue.destination as? ResultsViewController else { return }

        dest.usdAmount = usdAmount
        dest.results = results
    }
}



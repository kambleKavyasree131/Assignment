import UIKit

class AddAccountViewController: UIViewController {

    // TextFields
    let acctxt = UITextField()
    let balancetxt = UITextField()

    // Send account details to Home Screen
    var onSave: ((String, Double) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemGroupedBackground

        var isEditingAccount = false
        var existingAccountName = ""
        var existingBalance: Double = 0
        if isEditingAccount {
            acctxt.text = existingAccountName
            balancetxt.text = String(existingBalance)
        }
        // Navigation Bar
        navigationItem.title = "Add Account"

        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "Cancel",
            style: .plain,
            target: self,
            action: #selector(cancelAccount)
        )
        let buttonTitle = isEditingAccount ? "Edit":"save"

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: buttonTitle,
            style: .done,
            target: self,
            action: #selector(saveAccount)
        )

        // Heading
        let heading = UILabel()
        heading.text = "Add Account"
        heading.font = .systemFont(ofSize: 28, weight: .bold)
        heading.textAlignment = .center
        heading.frame = CGRect(x: 20, y: 40, width: 350, height: 50)
        view.addSubview(heading)

        // Account Name Label
        let accName = UILabel()
        accName.text = "Account Name"
        accName.frame = CGRect(x: 20, y: 130, width: 350, height: 30)
        view.addSubview(accName)

        // Account Name TextField
        acctxt.placeholder = "Enter account name"
        acctxt.borderStyle = .roundedRect
        acctxt.layer.borderColor = UIColor.systemBlue.cgColor
        acctxt.layer.borderWidth = 1.5
        acctxt.layer.cornerRadius = 8
        acctxt.frame = CGRect(x: 20, y: 165, width: 350, height: 45)
        view.addSubview(acctxt)

        // Balance Label
        let balance = UILabel()
        balance.text = "Balance"
        balance.frame = CGRect(x: 20, y: 235, width: 350, height: 30)
        view.addSubview(balance)

        // Balance TextField
        balancetxt.placeholder = "Enter balance"
        balancetxt.keyboardType = .decimalPad
        balancetxt.borderStyle = .roundedRect
        balancetxt.layer.borderColor = UIColor.systemBlue.cgColor
        balancetxt.layer.borderWidth = 1.5
        balancetxt.layer.cornerRadius = 8
        balancetxt.frame = CGRect(x: 20, y: 270, width: 350, height: 45)
        view.addSubview(balancetxt)

        // Add Account Button
        let addButton = UIButton(type: .system)
        addButton.setTitle("Add Account", for: .normal)
        addButton.backgroundColor = .systemBlue
        addButton.setTitleColor(.white, for: .normal)
        addButton.titleLabel?.font = .systemFont(ofSize: 18, weight: .bold)
        addButton.frame = CGRect(x: 20, y: 350, width: 350, height: 50)
        addButton.layer.cornerRadius = 10

        addButton.addTarget(
            self,
            action: #selector(saveAccount),
            for: .touchUpInside
        )

        view.addSubview(addButton)
    }

    // Cancel Function
    @objc func cancelAccount() {
        if let navigation = navigationController,
           navigation.presentingViewController != nil {
            navigation.dismiss(animated: true)
        } else {
            navigationController?.popViewController(animated: true)
        }
    }
    

    // Save Function
    @objc func saveAccount() {

        guard let name = acctxt.text,
              !name.trimmingCharacters(in: .whitespaces).isEmpty,
              let amountText = balancetxt.text,
              let amount = Double(amountText),
              amount >= 0 else {

            print("Enter valid details")
            return
        }

        onSave?(name, amount)

        dismiss(animated: true)
    }
}

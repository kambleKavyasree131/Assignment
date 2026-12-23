import UIKit

class ViewController: UIViewController {
    
    var savingsBalance: Double = 0
    var walletBalance: Double = 0
    var currentBalance: Double = 0
    
    // Labels
    let totalLabel = UILabel()
    let savingsAmount = UILabel()
    let walletAmount = UILabel()
    let currentAmount = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemGroupedBackground
        
        createHomeScreen()
        updateBalances()
    }
    
    func createHomeScreen() {
        
        // Heading
        let heading = UILabel()
        heading.text = "My Accounts"
        heading.font = .systemFont(ofSize: 28, weight: .bold)
        heading.frame = CGRect(x: 20, y: 100, width: 250, height: 50)
        view.addSubview(heading)
        
        // Plus Button
        let button = UIButton(type: .system)
        button.setTitle("+", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 30, weight: .bold)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.frame = CGRect(x: 330, y: 100, width: 45, height: 45)
        button.layer.cornerRadius = 22.5
        
        button.addTarget(
            self,
            action: #selector(addAccount),
            for: .touchUpInside
        )
        
        view.addSubview(button)
        // delete button
        let deleteButton = UIButton(type: .system)
        deleteButton.setTitle("Delete", for: .normal)
        deleteButton.setTitleColor(.red, for: .normal)
        deleteButton.tag = 0
        deleteButton.addTarget(self, action: #selector(deleteTapped), for: .touchUpInside)
        view.addSubview(deleteButton)
        // edit button
        let editButton = UIButton(type: .system)
        editButton.setTitle("Edit", for: .normal)
        editButton.backgroundColor = .systemOrange
        editButton.setTitleColor(.white, for: .normal)
        editButton.titleLabel?.font = .systemFont(ofSize: 16,weight: .bold)
        editButton.frame = CGRect(x: 20, y: 590, width: 350, height: 50)
        editButton.layer.cornerRadius = 10
        editButton.addTarget(self, action: #selector(editAccount), for: .touchUpInside)
        view.addSubview(editButton)
        
        // Total Balance Card
        let balance = UIView()
        balance.backgroundColor = .systemBlue
        balance.frame = CGRect(x: 20, y: 170, width: 350, height: 100)
        balance.layer.cornerRadius = 15
        view.addSubview(balance)
        
        let title = UILabel()
        title.text = "Total Balance"
        title.textColor = .white
        title.font = .systemFont(ofSize: 20, weight: .medium)
        title.frame = CGRect(x: 15, y: 10, width: 320, height: 30)
        balance.addSubview(title)
        
        totalLabel.textColor = .white
        totalLabel.font = .systemFont(ofSize: 24, weight: .bold)
        totalLabel.frame = CGRect(x: 15, y: 45, width: 320, height: 40)
        balance.addSubview(totalLabel)
        
        // Savings Card
        let savings = createAccountCard(
            name: "Savings Account",
            amountLabel: savingsAmount,
            vertical: 290
        )
        
        view.addSubview(savings)
        
        // Wallet Card
        let wallet = createAccountCard(
            name: "Wallet",
            amountLabel: walletAmount,
            vertical: 390
        )
        
        view.addSubview(wallet)
        
        // Current Account Card
        let current = createAccountCard(
            name: "Current Account",
            amountLabel: currentAmount,
            vertical: 490
        )
        
        view.addSubview(current)
    }
    
    // Create Account Card
    func createAccountCard(
        name: String,
        amountLabel: UILabel,
        vertical: CGFloat
    ) -> UIView {
        
        let card = UIView()
        card.backgroundColor = .white
        card.frame = CGRect(x: 20, y: vertical, width: 350, height: 80)
        card.layer.cornerRadius = 15
        
        let heading = UILabel()
        heading.text = name
        heading.font = .systemFont(ofSize: 18, weight: .medium)
        heading.frame = CGRect(x: 15, y: 10, width: 300, height: 25)
        card.addSubview(heading)
        
        amountLabel.text = "0"
        amountLabel.font = .systemFont(ofSize: 20, weight: .bold)
        amountLabel.frame = CGRect(x: 15, y: 40, width: 300, height: 30)
        card.addSubview(amountLabel)
        
        return card
    }
    
    // Update Total and Individual Balances
    func updateBalances() {
        
        totalLabel.text = "\(savingsBalance + walletBalance + currentBalance)"
        
        savingsAmount.text = "\(savingsBalance)"
        walletAmount.text = "\(walletBalance)"
        currentAmount.text = "\(currentBalance)"
    }
    // add account
    class AddAccountViewController: UIViewController {
        
        var onSave: ((String, Double) -> Void)?
        
        let nameField = UITextField()
        let amountField = UITextField()
        let typeControl = UISegmentedControl(items: ["Savings", "Wallet", "Current"])
        
        override func viewDidLoad() {
            super.viewDidLoad()
            view.backgroundColor = .white
            title = "Account Type"
            
            navigationItem.leftBarButtonItem = UIBarButtonItem(
                title: "Cancel", style: .plain, target: self, action: #selector(cancelTapped)
            )
            navigationItem.rightBarButtonItem = UIBarButtonItem(
                title: "Save", style: .done, target: self, action: #selector(saveTapped)
            )
            
            let label = UILabel()
            label.text = "Account Type"
            label.font = .boldSystemFont(ofSize: 16)
            label.frame = CGRect(x: 20, y: 120, width: 200, height: 25)
            view.addSubview(label)
            
            typeControl.selectedSegmentIndex = 0
            typeControl.frame = CGRect(x: 20, y: 150, width: 350, height: 35)
            view.addSubview(typeControl)
            
            
            let amountLabel = UILabel()
            amountLabel.text = "Amount"
            amountLabel.font = .boldSystemFont(ofSize: 16)
            amountLabel.frame = CGRect(x: 20, y: 210, width: 200, height: 25)
            view.addSubview(amountLabel)
            
            amountField.placeholder = "Enter amount"
            amountField.borderStyle = .roundedRect
            amountField.keyboardType = .numbersAndPunctuation
            amountField.frame = CGRect(x: 20, y: 240, width: 350, height: 45)
            view.addSubview(amountField)
        }
        
        @objc func cancelTapped() {
            dismiss(animated: true)
        }
        
        @objc func saveTapped() {
            
            let selectedIndex = typeControl.selectedSegmentIndex
            guard let name = typeControl.titleForSegment(at: selectedIndex) else { return }
            guard let amountText = amountField.text,
                  let amount = Double(amountText) else { return }
            if amount < 0 {
                let alert = UIAlertController(title: "Invalid Amount", message: "Amount should not be negative", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                present(alert,animated: true)
                return
            }
            print("Type: \(typeControl),Amount: \(amount)")
            onSave?(name, amount)
            dismiss(animated: true)
        }
    }
    @objc func addAccount() {
        let addScreen = AddAccountViewController()
        addScreen.onSave = { [weak self] name, amount in
            print("Name:\(name),Amount:\(amount)")
            guard let self = self else { return }
            switch name.lowercased().trimmingCharacters(in: .whitespaces) {
            case "savings", "savings account":
                self.savingsBalance += amount
            case "wallet":
                self.walletBalance += amount
            case "current", "current account":
                self.currentBalance += amount
            default: return
            }
            self.updateBalances()
        }
        let navigation = UINavigationController(rootViewController: addScreen)
        present(navigation, animated: true)
    }

    @objc func editAccount() {
        let editScreen = EditAccountViewController()
        editScreen.onUpdate = { [weak self] fromName, toName, amount in
            guard let self = self else { return }
            let from = fromName.lowercased().trimmingCharacters(in: .whitespaces)
            let to = toName.lowercased().trimmingCharacters(in: .whitespaces)
            switch from {
            case "savings", "savings account":
                if self.savingsBalance < amount { return }
                self.savingsBalance -= amount
            case "wallet":
                if self.walletBalance < amount { return }
                self.walletBalance -= amount
            case "current", "current account":
                if self.currentBalance < amount { return }
                self.currentBalance -= amount
            default: return
            }
            switch to {
            case "savings", "savings account":
                self.savingsBalance += amount
            case "wallet":
                self.walletBalance += amount
            case "current", "current account":
                self.currentBalance += amount
            default: return
            }
            self.updateBalances()
        }
        let navigation = UINavigationController(rootViewController: editScreen)
        present(navigation, animated: true)
    }
    @objc func deleteTapped(_ sender: UIButton) {
        if sender.tag == 0 {
            savingsBalance = 0
        }else if sender.tag == 1{
            walletBalance = 0
        }else {
            currentBalance = 0
        }
        updateBalances()
    }

    // To Edit
    class EditAccountViewController: UIViewController {
        
        var onUpdate: ((String, String, Double) -> Void)?
        
        let fromTxt = UITextField()
        let toTxt = UITextField()
        let amountTxt = UITextField()
        
        override func viewDidLoad() {
            super.viewDidLoad()
            view.backgroundColor = .systemGroupedBackground
            title = "Edit Account"
            
            navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelTapped))
            navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Update", style: .done, target: self, action: #selector(updateTapped))
            
            // From Field
            let fromLabel = UILabel()
            fromLabel.text = "From Account"
            fromLabel.frame = CGRect(x: 20, y: 120, width: 350, height: 30)
            view.addSubview(fromLabel)
            
            fromTxt.placeholder = "Savings / Wallet / Current"
            fromTxt.borderStyle = .roundedRect
            fromTxt.frame = CGRect(x: 20, y: 150, width: 350, height: 45)
            view.addSubview(fromTxt)
            
            // To Field
            let toLabel = UILabel()
            toLabel.text = "To Account"
            toLabel.frame = CGRect(x: 20, y: 210, width: 350, height: 30)
            view.addSubview(toLabel)
            
            toTxt.placeholder = "Savings / Wallet / Current"
            toTxt.borderStyle = .roundedRect
            toTxt.frame = CGRect(x: 20, y: 240, width: 350, height: 45)
            view.addSubview(toTxt)
            
            // Amount Field
            let amountLabel = UILabel()
            amountLabel.text = "Amount"
            amountLabel.frame = CGRect(x: 20, y: 300, width: 350, height: 30)
            view.addSubview(amountLabel)
            
            amountTxt.placeholder = "Enter amount"
            amountTxt.keyboardType = .decimalPad
            amountTxt.borderStyle = .roundedRect
            amountTxt.frame = CGRect(x: 20, y: 330, width: 350, height: 45)
            view.addSubview(amountTxt)
        }
        
        @objc func cancelTapped() {
            dismiss(animated: true)
        }
        
        @objc func updateTapped() {
            guard let from = fromTxt.text, !from.isEmpty,
                  let to = toTxt.text, !to.isEmpty,
                  let amountText = amountTxt.text,
                  let amount = Double(amountText), amount > 0 else {
                print("Enter valid details")
                return
            }
            onUpdate?(from, to, amount)
            dismiss(animated: true)
        }
    }
    class DeleteAccountViewController: UIViewController {
        var onDelete: ((String,Double)-> Void)?
        
        let nameField = UITextField()
        let amountField = UITextField()
        
        override func viewDidLoad() {
            super.viewDidLoad()
            view.backgroundColor = .white
            title = "Delete Money"
            
            navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .cancel, target: self, action: #selector(cancelTapped))
            navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .trash, target: self, action: #selector(deleteTapped))
            
            nameField.placeholder = "Account Name(savings / Wallet / Current)"
            nameField.borderStyle = .roundedRect
            nameField.placeholder = "Amount to Delete"
            nameField.keyboardType = .decimalPad
            nameField.borderStyle = .roundedRect
            
            let stack = UIStackView(arrangedSubviews: [nameField,amountField])
            stack.axis = .vertical
            stack.spacing = 16
            stack.translatesAutoresizingMaskIntoConstraints = false
            
            view.addSubview(stack)
            
            NSLayoutConstraint.activate([
                stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor,constant: 20),
                stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
                stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
            ])
        }
        @objc func cancelTapped() {
            dismiss(animated: true)
        }
        @objc func deleteTapped() {
            guard let name = nameField.text,!name.isEmpty,
                  let amountText = amountField.text, let amount = Double(amountText) else
            { return }
            
            onDelete?(name,amount)
            dismiss(animated: true)
        }
    }
}




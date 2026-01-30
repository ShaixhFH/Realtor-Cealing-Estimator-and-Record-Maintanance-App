import UIKit

struct Order: Codable {
    let planName: String
    let price: String
    let customerName: String
    let phoneNumber: String
    let address: String
    let selectedRooms: String
    let ceilingType: String
    let orderDate: Date
    var status: String // "Pending", "Completed", etc.
    
    static func saveOrders(_ orders: [Order]) {
        if let encoded = try? JSONEncoder().encode(orders) {
            UserDefaults.standard.set(encoded, forKey: "savedOrders")
        }
    }
    
    static func loadOrders() -> [Order] {
        if let data = UserDefaults.standard.data(forKey: "savedOrders"),
           let orders = try? JSONDecoder().decode([Order].self, from: data) {
            return orders
        }
        return []
    }
}

class OrderPlacementViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {
    
    // Plan options
    private let plans = [
        ("3 Marla", "$25,000"),
        ("5 Marla", "$45,000"),
        ("8 Marla", "$80,000"),
        ("10 Marla", "$120,000"),
        ("20 Marla", "$250,000")
    ]
    
    private let roomOptions = ["2 Rooms", "3 Rooms", "4 Rooms", "5 Rooms", "6 Rooms", "7 Rooms", "8 Rooms"]
    private let ceilingOptions = ["Flat Ceiling", "Vaulted Ceiling", "Tray Ceiling", "Coffered Ceiling", "Cathedral Ceiling"]
    
    // UI Components
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    // Plan Selection
    private let planLabel: UILabel = {
        let label = UILabel()
        label.text = "Select Plan:"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = UIColor(red: 0.13, green: 0.17, blue: 0.24, alpha: 1.0) // Dark blue-gray
        return label
    }()
    
    private let planTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Select a plan"
        tf.borderStyle = .roundedRect
        tf.textColor = .darkText
        tf.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1.0) // Light blue
        return tf
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        label.textColor = UIColor(red: 0.20, green: 0.78, blue: 0.35, alpha: 1.0) // Soft green
        return label
    }()
    
    private let planPicker = UIPickerView()
    
    // Customer Info
    private let nameTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Full Name"
        tf.borderStyle = .roundedRect
        tf.textColor = .darkText
        tf.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1.0) // Light blue
        return tf
    }()
    
    private let phoneTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Phone Number"
        tf.keyboardType = .phonePad
        tf.borderStyle = .roundedRect
        tf.textColor = .darkText
        tf.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1.0) // Light blue
        return tf
    }()
    
    private let addressTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Address"
        tf.borderStyle = .roundedRect
        tf.textColor = .darkText
        tf.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1.0) // Light blue
        return tf
    }()
    
    // Room Selection
    private let roomLabel: UILabel = {
        let label = UILabel()
        label.text = "Number of Rooms:"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = UIColor(red: 0.13, green: 0.17, blue: 0.24, alpha: 1.0) // Dark blue-gray
        return label
    }()
    
    private let roomTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Select number of rooms"
        tf.borderStyle = .roundedRect
        tf.textColor = .darkText
        tf.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1.0) // Light blue
        return tf
    }()
    
    private let roomPicker = UIPickerView()
    
    // Ceiling Type Selection
    private let ceilingLabel: UILabel = {
        let label = UILabel()
        label.text = "Ceiling Type:"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = UIColor(red: 0.13, green: 0.17, blue: 0.24, alpha: 1.0) // Dark blue-gray
        return label
    }()
    
    private let ceilingTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Select ceiling type"
        tf.borderStyle = .roundedRect
        tf.textColor = .darkText
        tf.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1.0) // Light blue
        tf.textAlignment = .left
        return tf
    }()
    
    private let ceilingPicker = UIPickerView()
    
    private let submitButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("PLACE ORDER", for: .normal)
        button.backgroundColor = UIColor(red: 0.00, green: 0.48, blue: 1.00, alpha: 1.0) // Vibrant blue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        return button
    }()
    
    var planName: String?
    var price: String?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupPickers()
        setupKeyboardHandling()
        setupCeilingPicker()
        
        if let planName = planName, let price = price {
            planTextField.text = planName
            priceLabel.text = price
        }
    }
    
    private func setupCeilingPicker() {
        ceilingPicker.delegate = self
        ceilingPicker.dataSource = self
        ceilingTextField.inputView = ceilingPicker
        
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(dismissPicker))
        toolbar.setItems([doneButton], animated: false)
        ceilingTextField.inputAccessoryView = toolbar
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor(red: 0.98, green: 0.98, blue: 1.0, alpha: 1.0) // Very light blue background
        title = "Place Order"
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        [planLabel, planTextField, priceLabel,
         nameTextField, phoneTextField, addressTextField,
         roomLabel, roomTextField, ceilingLabel, ceilingTextField,
         submitButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            planLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            planLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            planTextField.topAnchor.constraint(equalTo: planLabel.bottomAnchor, constant: 8),
            planTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            planTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            planTextField.heightAnchor.constraint(equalToConstant: 44),
            
            priceLabel.topAnchor.constraint(equalTo: planTextField.bottomAnchor, constant: 8),
            priceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            nameTextField.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: 20),
            nameTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            nameTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            nameTextField.heightAnchor.constraint(equalToConstant: 44),
            
            phoneTextField.topAnchor.constraint(equalTo: nameTextField.bottomAnchor, constant: 16),
            phoneTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            phoneTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            phoneTextField.heightAnchor.constraint(equalToConstant: 44),
            
            addressTextField.topAnchor.constraint(equalTo: phoneTextField.bottomAnchor, constant: 16),
            addressTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            addressTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            addressTextField.heightAnchor.constraint(equalToConstant: 44),
            
            roomLabel.topAnchor.constraint(equalTo: addressTextField.bottomAnchor, constant: 20),
            roomLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            roomTextField.topAnchor.constraint(equalTo: roomLabel.bottomAnchor, constant: 8),
            roomTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            roomTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            roomTextField.heightAnchor.constraint(equalToConstant: 44),
            
            ceilingLabel.topAnchor.constraint(equalTo: roomTextField.bottomAnchor, constant: 20),
            ceilingLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            ceilingTextField.topAnchor.constraint(equalTo: ceilingLabel.bottomAnchor, constant: 8),
            ceilingTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            ceilingTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            ceilingTextField.heightAnchor.constraint(equalToConstant: 44),
            
            submitButton.topAnchor.constraint(equalTo: ceilingTextField.bottomAnchor, constant: 30),
            submitButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            submitButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            submitButton.heightAnchor.constraint(equalToConstant: 50),
            submitButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30)
        ])
        
        submitButton.addTarget(self, action: #selector(submitOrder), for: .touchUpInside)
    }
    
    private func setupPickers() {
        planPicker.delegate = self
        planPicker.dataSource = self
        planTextField.inputView = planPicker
        
        roomPicker.delegate = self
        roomPicker.dataSource = self
        roomTextField.inputView = roomPicker
        
        ceilingPicker.delegate = self
        ceilingPicker.dataSource = self
        ceilingTextField.inputView = ceilingPicker
        
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(barButtonSystemItem: .done, target: self, action: #selector(dismissPicker))
        toolbar.setItems([doneButton], animated: true)
        
        planTextField.inputAccessoryView = toolbar
        roomTextField.inputAccessoryView = toolbar
        ceilingTextField.inputAccessoryView = toolbar
    }
    
    @objc private func dismissPicker() {
        view.endEditing(true)
    }
    
    // MARK: - PickerView DataSource & Delegate
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView == planPicker {
            return plans.count
        } else if pickerView == roomPicker {
            return roomOptions.count
        } else {
            return ceilingOptions.count
        }
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if pickerView == planPicker {
            return plans[row].0
        } else if pickerView == roomPicker {
            return roomOptions[row]
        } else {
            return ceilingOptions[row]
        }
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView == planPicker {
            planTextField.text = plans[row].0
            priceLabel.text = plans[row].1
        } else if pickerView == roomPicker {
            roomTextField.text = roomOptions[row]
        } else {
            ceilingTextField.text = ceilingOptions[row]
        }
    }
    
    @objc private func submitOrder() {
        guard let plan = planTextField.text, !plan.isEmpty,
              let name = nameTextField.text, !name.isEmpty,
              let phone = phoneTextField.text, !phone.isEmpty,
              let address = addressTextField.text, !address.isEmpty,
              let rooms = roomTextField.text, !rooms.isEmpty,
              let ceilingType = ceilingTextField.text, !ceilingType.isEmpty else {
            showAlert(title: "Missing Information", message: "Please fill all required fields")
            return
        }
        
        let price = priceLabel.text ?? ""
        
        let newOrder = Order(
            planName: plan,
            price: price,
            customerName: name,
            phoneNumber: phone,
            address: address,
            selectedRooms: rooms,
            ceilingType: ceilingType,
            orderDate: Date(),
            status: "Pending"
        )
        
        var existingOrders = Order.loadOrders()
        existingOrders.append(newOrder)
        Order.saveOrders(existingOrders)
        
        let pendingVC = PendingProjectViewController()
        navigationController?.pushViewController(pendingVC, animated: true)
    }
    
    private func setupKeyboardHandling() {
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    @objc private func keyboardWillShow(notification: NSNotification) {
        guard let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue else { return }
        scrollView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: keyboardSize.height, right: 0)
    }
    
    @objc private func keyboardWillHide() {
        scrollView.contentInset = .zero
    }
    
    private func showAlert(title: String, message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in
            completion?()
        })
        present(alert, animated: true)
    }
}

// MARK: - PendingProjectViewController
class PendingProjectViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    private let tableView: UITableView = {
        let table = UITableView()
        table.register(UITableViewCell.self, forCellReuseIdentifier: "OrderCell")
        return table
    }()
    
    private var orders: [Order] = Order.loadOrders()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        title = "Pending Projects"
        view.backgroundColor = UIColor(red: 0.98, green: 0.98, blue: 1.0, alpha: 1.0) // Very light blue
        
        // Add "Back to Home" button
        let homeButton = UIBarButtonItem(title: "Home", style: .plain, target: self, action: #selector(goToHome))
        homeButton.tintColor = UIColor(red: 0.00, green: 0.48, blue: 1.00, alpha: 1.0) // Vibrant blue
        navigationItem.rightBarButtonItem = homeButton
    }
    
    private func setupUI() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return orders.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "OrderCell", for: indexPath)
        let order = orders[indexPath.row]
        cell.textLabel?.text = "\(order.planName) - \(order.customerName) (\(order.status))"
        cell.textLabel?.textColor = .darkText
        cell.backgroundColor = UIColor(red: 0.95, green: 0.97, blue: 1.0, alpha: 1.0) // Light blue
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60
    }
    
    @objc private func goToHome() {
        let homeVC = HomePage()
        homeVC.modalPresentationStyle = .fullScreen
        navigationController?.present(homeVC, animated: true)
    }
}

// MARK: - HomePage (Placeholder)
class HomePage: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.98, green: 0.98, blue: 1.0, alpha: 1.0) // Very light blue
        title = "Home"
    }
}

#Preview {
    OrderPlacementViewController()
}
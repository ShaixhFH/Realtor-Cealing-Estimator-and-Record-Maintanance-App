import UIKit

struct Order: Codable {
    let planName: String
    let price: String
    let customerName: String
    let phoneNumber: String
    let address: String
    let area: String
    let selectedRooms: String
    let ceilingType: String
    let hookType: String
    let bindingType: String
    let isUrgent: Bool
    let height: Int
    let width: Int
    let totalArea: Double
    let totalPrice: Double
    let orderDate: Date
    var status: String // "Pending", "Completed", etc.
}

class OrderPlacementViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {
    
    // Plan options
    private let plans = [
        ("3 Marla", "Rs. 80,000 - Rs. 90,000"),
        ("5 Marla", "Rs. 100,000 - Rs. 110,000"),
        ("8 Marla", "Rs. 150,000 - Rs. 160,000"),
        ("10 Marla", "Rs. 180,000 - Rs. 190,000"),
        ("20 Marla", "Rs. 200,000 - Rs. 210,000")
    ]
    
    private let roomOptions = ["2 Rooms", "3 Rooms", "4 Rooms", "5 Rooms", "6 Rooms", "7 Rooms", "8 Rooms"]
    private let ceilingOptions = ["Basic Gypsum", "Standard Gypsum", "Premium Gypsum", "Designer Gypsum", "Luxury Custom"]
    private let hookOptions = ["Standard Hooks", "Premium Hooks", "Decorative Hooks", "Heavy Duty Hooks"]
    private let bindingOptions = ["Standard Binding", "Reinforced Binding", "Decorative Binding", "Flexible Binding"]
    private let urgentOptions = ["Normal", "Urgent"]
    
    // UI Components
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    // Plan Selection
    private let planLabel: UILabel = {
        let label = UILabel()
        label.text = "Select Plan:"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = .darkGray
        return label
    }()
    
    private let planTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Select a plan"
        tf.borderStyle = .roundedRect
        tf.tintColor = .clear
        return tf
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        label.textColor = UIColor(red: 0.20, green: 0.78, blue: 0.35, alpha: 1.00)
        return label
    }()
    
    private let planPicker = UIPickerView()
    
    // Customer Info
    private let nameTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Full Name"
        tf.borderStyle = .roundedRect
        return tf
    }()
    
    private let phoneTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Phone Number"
        tf.keyboardType = .phonePad
        tf.borderStyle = .roundedRect
        return tf
    }()
    
    private let addressTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Address"
        tf.borderStyle = .roundedRect
        return tf
    }()
    
    private let areaTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Area (e.g. DHA Phase 5)"
        tf.borderStyle = .roundedRect
        return tf
    }()
    
    // Dimensions
    private let heightTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Height (ft)"
        tf.keyboardType = .numberPad
        tf.borderStyle = .roundedRect
        return tf
    }()
    
    private let widthTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Width (ft)"
        tf.keyboardType = .numberPad
        tf.borderStyle = .roundedRect
        return tf
    }()
    
    // Room Selection
    private let roomLabel: UILabel = {
        let label = UILabel()
        label.text = "Number of Rooms:"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = .darkGray
        return label
    }()
    
    private let roomTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Select number of rooms"
        tf.borderStyle = .roundedRect
        tf.tintColor = .clear
        return tf
    }()
    
    private let roomPicker = UIPickerView()
    
    // Ceiling Type Selection
    private let ceilingLabel: UILabel = {
        let label = UILabel()
        label.text = "Ceiling Type:"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = .darkGray
        return label
    }()
    
    private let ceilingTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Select ceiling type"
        tf.borderStyle = .roundedRect
        tf.tintColor = .clear
        return tf
    }()
    
    private let ceilingPicker = UIPickerView()
    
    // Hook Type Selection
    private let hookLabel: UILabel = {
        let label = UILabel()
        label.text = "Hook Type:"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = .darkGray
        return label
    }()
    
    private let hookTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Select hook type"
        tf.borderStyle = .roundedRect
        tf.tintColor = .clear
        return tf
    }()
    
    private let hookPicker = UIPickerView()
    
    // Binding Type Selection
    private let bindingLabel: UILabel = {
        let label = UILabel()
        label.text = "Binding Type:"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = .darkGray
        return label
    }()
    
    private let bindingTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Select binding type"
        tf.borderStyle = .roundedRect
        tf.tintColor = .clear
        return tf
    }()
    
    private let bindingPicker = UIPickerView()
    
    // Urgent Selection
    private let urgentLabel: UILabel = {
        let label = UILabel()
        label.text = "Urgency:"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = .darkGray
        return label
    }()
    
    private let urgentTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Select urgency"
        tf.borderStyle = .roundedRect
        tf.tintColor = .clear
        return tf
    }()
    
    private let urgentPicker = UIPickerView()
    
    private let submitButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("PLACE ORDER", for: .normal)
        button.backgroundColor = UIColor(red: 0.20, green: 0.78, blue: 0.35, alpha: 1.00)
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        return button
    }()
    
    // Data storage arrays
    private var selectedCeilingCategory = UserDefaults.standard.array(forKey: "CeilingCategory") as? [String] ?? []
    private var selectedHookCategory = UserDefaults.standard.array(forKey: "HookCategory") as? [String] ?? []
    private var selectedBindingCategory = UserDefaults.standard.array(forKey: "BindingCategory") as? [String] ?? []
    private var selectedUrgentCategory = UserDefaults.standard.array(forKey: "UrgentCategory") as? [String] ?? []
    private var nameArray = UserDefaults.standard.array(forKey: "Name") as? [String] ?? []
    private var addressArray = UserDefaults.standard.array(forKey: "Address") as? [String] ?? []
    private var areaArray = UserDefaults.standard.array(forKey: "Area") as? [String] ?? []
    private var phoneNumberArray = UserDefaults.standard.array(forKey: "PhoneNumber") as? [String] ?? []
    private var totalAreaArray = UserDefaults.standard.array(forKey: "Total_Area") as? [Double] ?? []
    private var totalPriceArray = UserDefaults.standard.array(forKey: "TotalPrice") as? [Double] ?? []
    private var startDatesArray = UserDefaults.standard.array(forKey: "StartDates") as? [Date] ?? []
    
    var planName: String?
    var price: String?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupPickers()
        setupKeyboardHandling()
        
        if let planName = planName, let price = price {
            planTextField.text = planName
            priceLabel.text = price
        }
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor(red: 0.95, green: 0.95, blue: 0.96, alpha: 1.00)
        title = "Place Order"
        
        // Setup navigation bar
        navigationController?.navigationBar.barTintColor = UIColor(red: 0.20, green: 0.78, blue: 0.35, alpha: 1.00)
        navigationController?.navigationBar.tintColor = .white
        navigationController?.navigationBar.titleTextAttributes = [.foregroundColor: UIColor.white]
        
        // Setup scroll view
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        // Add all subviews
        [planLabel, planTextField, priceLabel,
         nameTextField, phoneTextField, addressTextField, areaTextField,
         heightTextField, widthTextField,
         roomLabel, roomTextField,
         ceilingLabel, ceilingTextField,
         hookLabel, hookTextField,
         bindingLabel, bindingTextField,
         urgentLabel, urgentTextField,
         submitButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
        
        // Setup constraints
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
            
            // Plan selection
            planLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            planLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            planTextField.topAnchor.constraint(equalTo: planLabel.bottomAnchor, constant: 8),
            planTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            planTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            planTextField.heightAnchor.constraint(equalToConstant: 44),
            
            priceLabel.topAnchor.constraint(equalTo: planTextField.bottomAnchor, constant: 8),
            priceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            // Customer info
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
            
            areaTextField.topAnchor.constraint(equalTo: addressTextField.bottomAnchor, constant: 16),
            areaTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            areaTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            areaTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // Dimensions
            heightTextField.topAnchor.constraint(equalTo: areaTextField.bottomAnchor, constant: 16),
            heightTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            heightTextField.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.45),
            heightTextField.heightAnchor.constraint(equalToConstant: 44),
            
            widthTextField.topAnchor.constraint(equalTo: areaTextField.bottomAnchor, constant: 16),
            widthTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            widthTextField.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.45),
            widthTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // Room selection
            roomLabel.topAnchor.constraint(equalTo: heightTextField.bottomAnchor, constant: 20),
            roomLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            roomTextField.topAnchor.constraint(equalTo: roomLabel.bottomAnchor, constant: 8),
            roomTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            roomTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            roomTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // Ceiling type selection
            ceilingLabel.topAnchor.constraint(equalTo: roomTextField.bottomAnchor, constant: 20),
            ceilingLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            ceilingTextField.topAnchor.constraint(equalTo: ceilingLabel.bottomAnchor, constant: 8),
            ceilingTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            ceilingTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            ceilingTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // Hook type selection
            hookLabel.topAnchor.constraint(equalTo: ceilingTextField.bottomAnchor, constant: 20),
            hookLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            hookTextField.topAnchor.constraint(equalTo: hookLabel.bottomAnchor, constant: 8),
            hookTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            hookTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            hookTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // Binding type selection
            bindingLabel.topAnchor.constraint(equalTo: hookTextField.bottomAnchor, constant: 20),
            bindingLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            bindingTextField.topAnchor.constraint(equalTo: bindingLabel.bottomAnchor, constant: 8),
            bindingTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            bindingTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            bindingTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // Urgent selection
            urgentLabel.topAnchor.constraint(equalTo: bindingTextField.bottomAnchor, constant: 20),
            urgentLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            urgentTextField.topAnchor.constraint(equalTo: urgentLabel.bottomAnchor, constant: 8),
            urgentTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            urgentTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            urgentTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // Submit button
            submitButton.topAnchor.constraint(equalTo: urgentTextField.bottomAnchor, constant: 30),
            submitButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            submitButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            submitButton.heightAnchor.constraint(equalToConstant: 50),
            submitButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30)
        ])
        
        submitButton.addTarget(self, action: #selector(submitOrder), for: .touchUpInside)
    }
    
    private func setupPickers() {
        // Configure all pickers
        planPicker.delegate = self
        planPicker.dataSource = self
        planTextField.inputView = planPicker
        
        roomPicker.delegate = self
        roomPicker.dataSource = self
        roomTextField.inputView = roomPicker
        
        ceilingPicker.delegate = self
        ceilingPicker.dataSource = self
        ceilingTextField.inputView = ceilingPicker
        
        hookPicker.delegate = self
        hookPicker.dataSource = self
        hookTextField.inputView = hookPicker
        
        bindingPicker.delegate = self
        bindingPicker.dataSource = self
        bindingTextField.inputView = bindingPicker
        
        urgentPicker.delegate = self
        urgentPicker.dataSource = self
        urgentTextField.inputView = urgentPicker
        
        // Add toolbar with done button to all pickers
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(dismissPicker))
        let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        toolbar.setItems([flexibleSpace, doneButton], animated: false)
        
        planTextField.inputAccessoryView = toolbar
        roomTextField.inputAccessoryView = toolbar
        ceilingTextField.inputAccessoryView = toolbar
        hookTextField.inputAccessoryView = toolbar
        bindingTextField.inputAccessoryView = toolbar
        urgentTextField.inputAccessoryView = toolbar
        
        // Add dropdown icons
        addDropdownIcon(to: planTextField)
        addDropdownIcon(to: roomTextField)
        addDropdownIcon(to: ceilingTextField)
        addDropdownIcon(to: hookTextField)
        addDropdownIcon(to: bindingTextField)
        addDropdownIcon(to: urgentTextField)
    }
    
    private func addDropdownIcon(to textField: UITextField) {
        let dropdownIcon = UIImageView(image: UIImage(systemName: "chevron.down"))
        dropdownIcon.tintColor = .gray
        textField.rightView = dropdownIcon
        textField.rightViewMode = .always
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
        } else if pickerView == ceilingPicker {
            return ceilingOptions.count
        } else if pickerView == hookPicker {
            return hookOptions.count
        } else if pickerView == bindingPicker {
            return bindingOptions.count
        } else {
            return urgentOptions.count
        }
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if pickerView == planPicker {
            return plans[row].0
        } else if pickerView == roomPicker {
            return roomOptions[row]
        } else if pickerView == ceilingPicker {
            return ceilingOptions[row]
        } else if pickerView == hookPicker {
            return hookOptions[row]
        } else if pickerView == bindingPicker {
            return bindingOptions[row]
        } else {
            return urgentOptions[row]
        }
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView == planPicker {
            planTextField.text = plans[row].0
            priceLabel.text = plans[row].1
        } else if pickerView == roomPicker {
            roomTextField.text = roomOptions[row]
        } else if pickerView == ceilingPicker {
            ceilingTextField.text = ceilingOptions[row]
        } else if pickerView == hookPicker {
            hookTextField.text = hookOptions[row]
        } else if pickerView == bindingPicker {
            bindingTextField.text = bindingOptions[row]
        } else {
            urgentTextField.text = urgentOptions[row]
        }
    }
    
    @objc private func submitOrder() {
        guard let plan = planTextField.text, !plan.isEmpty,
              let name = nameTextField.text, !name.isEmpty,
              let phone = phoneTextField.text, !phone.isEmpty,
              let address = addressTextField.text, !address.isEmpty,
              let area = areaTextField.text, !area.isEmpty,
              let heightStr = heightTextField.text, !heightStr.isEmpty,
              let widthStr = widthTextField.text, !widthStr.isEmpty,
              let rooms = roomTextField.text, !rooms.isEmpty,
              let ceilingType = ceilingTextField.text, !ceilingType.isEmpty,
              let hookType = hookTextField.text, !hookType.isEmpty,
              let bindingType = bindingTextField.text, !bindingType.isEmpty,
              let urgency = urgentTextField.text, !urgency.isEmpty else {
            showAlert(title: "Missing Information", message: "Please fill all required fields")
            return
        }
        
        guard let height = Int(heightStr), let width = Int(widthStr) else {
            showAlert(title: "Invalid Dimensions", message: "Please enter valid height and width")
            return
        }
        
        let price = priceLabel.text ?? ""
        let totalArea = Double(height * width)
        let isUrgent = urgency == "Urgent"
        
        // Calculate price based on area and urgency
        let basePrice = Double(price.components(separatedBy: CharacterSet.decimalDigits.inverted)
            .joined()) ?? 0
        let totalPrice = isUrgent ? basePrice * 1.2 : basePrice
        
        // Create new order
        let newOrder = Order(
            planName: plan,
            price: "Rs. \(Int(totalPrice))",
            customerName: name,
            phoneNumber: phone,
            address: address,
            area: area,
            selectedRooms: rooms,
            ceilingType: ceilingType,
            hookType: hookType,
            bindingType: bindingType,
            isUrgent: isUrgent,
            height: height,
            width: width,
            totalArea: totalArea,
            totalPrice: totalPrice,
            orderDate: Date(),
            status: "Pending"
        )
        
        // Save to UserDefaults arrays
        selectedCeilingCategory.append(ceilingType)
        selectedHookCategory.append(hookType)
        selectedBindingCategory.append(bindingType)
        selectedUrgentCategory.append(urgency)
        nameArray.append(name)
        addressArray.append(address)
        areaArray.append(area)
        phoneNumberArray.append(phone)
        totalAreaArray.append(totalArea)
        totalPriceArray.append(totalPrice)
        startDatesArray.append(Date())
        
        saveSelection()
        
        // Save to orders list
        var existingOrders = Order.loadOrders()
        existingOrders.append(newOrder)
        Order.saveOrders(existingOrders)
        
        showAlert(title: "Order Placed", message: "Your order has been submitted successfully!") {
            // Navigate to home screen
            
                let nav = HomePage()
                nav.modalPresentationStyle = .fullScreen
                self.present(nav, animated: false, completion: nil)
            if let navigationController = self.navigationController {
                for controller in navigationController.viewControllers {
                    if controller is HomePage {
                        navigationController.popToViewController(controller, animated: true)
                        break
                    }
                }
            }
        }
    }
    
    private func saveSelection() {
        UserDefaults.standard.set(nameArray, forKey: "Name")
        UserDefaults.standard.set(addressArray, forKey: "Address")
        UserDefaults.standard.set(phoneNumberArray, forKey: "PhoneNumber")
        UserDefaults.standard.set(areaArray, forKey: "Area")
        UserDefaults.standard.set(totalAreaArray, forKey: "Total_Area")
        UserDefaults.standard.set(totalPriceArray, forKey: "TotalPrice")
        UserDefaults.standard.set(selectedUrgentCategory, forKey: "UrgentCategory")
        UserDefaults.standard.set(selectedCeilingCategory, forKey: "CeilingCategory")
        UserDefaults.standard.set(selectedBindingCategory, forKey: "BindingCategory")
        UserDefaults.standard.set(selectedHookCategory, forKey: "HookCategory")
        UserDefaults.standard.set(startDatesArray, forKey: "StartDates")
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

class PendingOrdersViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    private var orders: [Order] = []
    private let tableView = UITableView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        loadOrders()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadOrders()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        title = "Pending Orders"
        
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "OrderCell")
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func loadOrders() {
        orders = Order.loadOrders().filter { $0.status == "Pending" }
        tableView.reloadData()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return orders.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "OrderCell", for: indexPath)
        let order = orders[indexPath.row]
        
        var content = cell.defaultContentConfiguration()
        content.text = "\(order.planName) - \(order.price)"
        content.secondaryText = """
        Customer: \(order.customerName)
        Phone: \(order.phoneNumber)
        Address: \(order.address)
        Area: \(order.area)
        Rooms: \(order.selectedRooms)
        Ceiling: \(order.ceilingType)
        Hook: \(order.hookType)
        Binding: \(order.bindingType)
        Urgent: \(order.isUrgent ? "Yes" : "No")
        Dimensions: \(order.height)ft x \(order.width)ft
        Total Area: \(order.totalArea) sq ft
        Date: \(formattedDate(order.orderDate))
        """
        content.secondaryTextProperties.numberOfLines = 0
        cell.contentConfiguration = content
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 280
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

#Preview {
    let navController = UINavigationController(rootViewController: OrderPlacementViewController())
    return navController
}

extension Order {
    static func loadOrders() -> [Order] {
        if let data = UserDefaults.standard.data(forKey: "SavedOrders") {
            let decoder = JSONDecoder()
            if let decoded = try? decoder.decode([Order].self, from: data) {
                return decoded
            }
        }
        return []
    }
    
    static func saveOrders(_ orders: [Order]) {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(orders) {
            UserDefaults.standard.set(encoded, forKey: "SavedOrders")
        }
    }
}











//import UIKit
//
//struct Order: Codable {
//    let planName: String
//    let price: String
//    let customerName: String
//    let phoneNumber: String
//    let address: String
//    let selectedRooms: String
//    let ceilingType: String
//    let orderDate: Date
//    var status: String // "Pending", "Completed", etc.
//    
//    static func saveOrders(_ orders: [Order]) {
//        if let encoded = try? JSONEncoder().encode(orders) {
//            UserDefaults.standard.set(encoded, forKey: "savedOrders")
//        }
//    }
//    
//    static func loadOrders() -> [Order] {
//        if let data = UserDefaults.standard.data(forKey: "savedOrders"),
//           let orders = try? JSONDecoder().decode([Order].self, from: data) {
//            return orders
//        }
//        return []
//    }
//}
//
//class OrderPlacementViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {
//    
//    // Plan options
//    private let plans = [
//        ("3 Marla", "$25,000"),
//        ("5 Marla", "$45,000"),
//        ("8 Marla", "$80,000"),
//        ("10 Marla", "$120,000"),
//        ("20 Marla", "$250,000")
//    ]
//    
//    private let roomOptions = ["2 Rooms", "3 Rooms", "4 Rooms", "5 Rooms", "6 Rooms", "7 Rooms", "8 Rooms"]
//    private let ceilingOptions = ["Flat Ceiling", "Vaulted Ceiling", "Tray Ceiling", "Coffered Ceiling", "Cathedral Ceiling"]
//    
//    // UI Components
//    private let scrollView = UIScrollView()
//    private let contentView = UIView()
//    
//    // Plan Selection
//    private let planLabel: UILabel = {
//        let label = UILabel()
//        label.text = "Select Plan:"
//        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
//        return label
//    }()
//    
//    private let planTextField: UITextField = {
//        let tf = UITextField()
//        tf.placeholder = "Select a plan"
//        tf.borderStyle = .roundedRect
//        return tf
//    }()
//    
//    private let priceLabel: UILabel = {
//        let label = UILabel()
//        label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
//        label.textColor = .systemGreen
//        return label
//    }()
//    
//    private let planPicker = UIPickerView()
//    
//    // Customer Info
//    private let nameTextField: UITextField = {
//        let tf = UITextField()
//        tf.placeholder = "Full Name"
//        tf.borderStyle = .roundedRect
//        return tf
//    }()
//    
//    private let phoneTextField: UITextField = {
//        let tf = UITextField()
//        tf.placeholder = "Phone Number"
//        tf.keyboardType = .phonePad
//        tf.borderStyle = .roundedRect
//        return tf
//    }()
//    
//    private let addressTextField: UITextField = {
//        let tf = UITextField()
//        tf.placeholder = "Address"
//        tf.borderStyle = .roundedRect
//        return tf
//    }()
//    
//    // Room Selection
//    private let roomLabel: UILabel = {
//        let label = UILabel()
//        label.text = "Number of Rooms:"
//        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
//        return label
//    }()
//    
//    private let roomTextField: UITextField = {
//        let tf = UITextField()
//        tf.placeholder = "Select number of rooms"
//        tf.borderStyle = .roundedRect
//        return tf
//    }()
//    
//    private let roomPicker = UIPickerView()
//    
//    // Ceiling Type Selection
//    private let ceilingLabel: UILabel = {
//        let label = UILabel()
//        label.text = "Ceiling Type:"
//        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
//        return label
//    }()
//    
//    private let ceilingTextField: UITextField = {
//        let tf = UITextField()
//        tf.placeholder = "Select ceiling type"
//        tf.borderStyle = .roundedRect
//        tf.textAlignment = .left
//        return tf
//    }()
//    
//    private let ceilingPicker = UIPickerView()
//    
//    private let submitButton: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("PLACE ORDER", for: .normal)
//        button.backgroundColor = .systemBlue
//        button.setTitleColor(.white, for: .normal)
//        button.layer.cornerRadius = 8
//        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
//        return button
//    }()
//    
//    var planName: String?
//    var price: String?
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        setupUI()
//        setupPickers()
//        setupKeyboardHandling()
//        setupCeilingPicker()
//        
//        if let planName = planName, let price = price {
//            planLabel.text = planName
//            priceLabel.text = price
//        }
//    }
//    
//    private func setupCeilingPicker() {
//        // Set up the picker
//        ceilingPicker.delegate = self
//        ceilingPicker.dataSource = self
//        ceilingTextField.inputView = ceilingPicker
//        
//        // Add toolbar with Done button
//        let toolbar = UIToolbar()
//        toolbar.sizeToFit()
//        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(dismissPicker))
//        toolbar.setItems([doneButton], animated: false)
//        ceilingTextField.inputAccessoryView = toolbar
//    }
//    
//    private func setupUI() {
//        view.backgroundColor = .white
//        title = "Place Order"
//        
//        // Setup scroll view
//        scrollView.translatesAutoresizingMaskIntoConstraints = false
//        contentView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(scrollView)
//        scrollView.addSubview(contentView)
//        
//        // Add all subviews
//        [planLabel, planTextField, priceLabel,
//         nameTextField, phoneTextField, addressTextField,
//         roomLabel, roomTextField, ceilingLabel, ceilingTextField,
//         submitButton].forEach {
//            $0.translatesAutoresizingMaskIntoConstraints = false
//            contentView.addSubview($0)
//        }
//        
//        // Setup constraints
//        NSLayoutConstraint.activate([
//            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
//            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
//            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
//            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//            
//            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
//            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
//            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
//            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
//            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
//            
//            // Plan selection
//            planLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
//            planLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            
//            planTextField.topAnchor.constraint(equalTo: planLabel.bottomAnchor, constant: 8),
//            planTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            planTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            planTextField.heightAnchor.constraint(equalToConstant: 44),
//            
//            priceLabel.topAnchor.constraint(equalTo: planTextField.bottomAnchor, constant: 8),
//            priceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            
//            // Customer info
//            nameTextField.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: 20),
//            nameTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            nameTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            nameTextField.heightAnchor.constraint(equalToConstant: 44),
//            
//            phoneTextField.topAnchor.constraint(equalTo: nameTextField.bottomAnchor, constant: 16),
//            phoneTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            phoneTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            phoneTextField.heightAnchor.constraint(equalToConstant: 44),
//            
//            addressTextField.topAnchor.constraint(equalTo: phoneTextField.bottomAnchor, constant: 16),
//            addressTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            addressTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            addressTextField.heightAnchor.constraint(equalToConstant: 44),
//            
//            // Room selection
//            roomLabel.topAnchor.constraint(equalTo: addressTextField.bottomAnchor, constant: 20),
//            roomLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            
//            roomTextField.topAnchor.constraint(equalTo: roomLabel.bottomAnchor, constant: 8),
//            roomTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            roomTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            roomTextField.heightAnchor.constraint(equalToConstant: 44),
//            
//            // Ceiling type selection
//            ceilingLabel.topAnchor.constraint(equalTo: roomTextField.bottomAnchor, constant: 20),
//            ceilingLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            
//            ceilingTextField.topAnchor.constraint(equalTo: ceilingLabel.bottomAnchor, constant: 8),
//            ceilingTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            ceilingTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            ceilingTextField.heightAnchor.constraint(equalToConstant: 44),
//            
//            // Submit button
//            submitButton.topAnchor.constraint(equalTo: ceilingTextField.bottomAnchor, constant: 30),
//            submitButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            submitButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            submitButton.heightAnchor.constraint(equalToConstant: 50),
//            submitButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30)
//        ])
//        
//        submitButton.addTarget(self, action: #selector(submitOrder), for: .touchUpInside)
//    }
//    
//    private func setupPickers() {
//        planPicker.delegate = self
//        planPicker.dataSource = self
//        planTextField.inputView = planPicker
//        
//        roomPicker.delegate = self
//        roomPicker.dataSource = self
//        roomTextField.inputView = roomPicker
//        
//        ceilingPicker.delegate = self
//        ceilingPicker.dataSource = self
//        ceilingTextField.inputView = ceilingPicker
//        
//        // Add toolbar with done button
//        let toolbar = UIToolbar()
//        toolbar.sizeToFit()
//        let doneButton = UIBarButtonItem(barButtonSystemItem: .done, target: self, action: #selector(dismissPicker))
//        toolbar.setItems([doneButton], animated: true)
//        
//        planTextField.inputAccessoryView = toolbar
//        roomTextField.inputAccessoryView = toolbar
//        ceilingTextField.inputAccessoryView = toolbar
//    }
//    
//    @objc private func dismissPicker() {
//        view.endEditing(true)
//    }
//    
//    // MARK: - PickerView DataSource & Delegate
//    func numberOfComponents(in pickerView: UIPickerView) -> Int {
//        return 1
//    }
//    
//    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
//        if pickerView == planPicker {
//            return plans.count
//        } else if pickerView == roomPicker {
//            return roomOptions.count
//        } else {
//            return ceilingOptions.count
//        }
//    }
//    
//    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
//        if pickerView == planPicker {
//            return plans[row].0
//        } else if pickerView == roomPicker {
//            return roomOptions[row]
//        } else {
//            return ceilingOptions[row]
//        }
//    }
//    
//    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
//        if pickerView == planPicker {
//            planTextField.text = plans[row].0
//            priceLabel.text = plans[row].1
//        } else if pickerView == roomPicker {
//            roomTextField.text = roomOptions[row]
//        } else {
//            ceilingTextField.text = ceilingOptions[row]
//        }
//    }
//    
//    @objc private func submitOrder() {
//        guard let plan = planTextField.text, !plan.isEmpty,
//              let name = nameTextField.text, !name.isEmpty,
//              let phone = phoneTextField.text, !phone.isEmpty,
//              let address = addressTextField.text, !address.isEmpty,
//              let rooms = roomTextField.text, !rooms.isEmpty,
//              let ceilingType = ceilingTextField.text, !ceilingType.isEmpty else {
//            showAlert(title: "Missing Information", message: "Please fill all required fields")
//            return
//        }
//        
//        let price = priceLabel.text ?? ""
//        
//        let newOrder = Order(
//            planName: plan,
//            price: price,
//            customerName: name,
//            phoneNumber: phone,
//            address: address,
//            selectedRooms: rooms,
//            ceilingType: ceilingType,
//            orderDate: Date(),
//            status: "Pending"
//        )
//        
//        var existingOrders = Order.loadOrders()
//        existingOrders.append(newOrder)
//        Order.saveOrders(existingOrders)
//        
//        showAlert(title: "Order Placed", message: "Your order has been submitted successfully!") {
//            self.navigationController?.popViewController(animated: true)
//        }
//    }
//    
//    // Rest of the methods (keyboard handling, alerts) remain the same...
//    private func setupKeyboardHandling() {
//        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
//        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
//    }
//    
//    @objc private func keyboardWillShow(notification: NSNotification) {
//        guard let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue else { return }
//        scrollView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: keyboardSize.height, right: 0)
//    }
//    
//    @objc private func keyboardWillHide() {
//        scrollView.contentInset = .zero
//    }
//    
//    private func showAlert(title: String, message: String, completion: (() -> Void)? = nil) {
//        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
//        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in
//            completion?()
//        })
//        present(alert, animated: true)
//    }
//}
//
//
//#Preview {
//    OrderPlacementViewController()
//}

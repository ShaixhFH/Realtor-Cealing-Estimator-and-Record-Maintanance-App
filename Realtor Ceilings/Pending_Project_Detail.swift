import UIKit

class Pending_Project_Detail: UIViewController {
        
    let receiptVC = ProjectCompletionReceipt()
    
    var completeDate: Date? = nil
    let txtC = UITextField()
    let datePicker = UIDatePicker()
//    var tempIndex: Int?
    
    let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.translatesAutoresizingMaskIntoConstraints = false
        sv.alwaysBounceVertical = true
        return sv
    }()
    
    let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // Completed Projects Data
    var CTArea = UserDefaults.standard.array(forKey: "CompT_Area") as? [Double] ?? []
    var CTExpense = UserDefaults.standard.array(forKey: "CompTExpense") as? [Double] ?? []
    var CTCeilingCategory = UserDefaults.standard.array(forKey: "CompTCeilingCategory") as? [String] ?? []
    var CTHookCategory = UserDefaults.standard.array(forKey: "CompTHookCategory") as? [String] ?? []
    var CTBindingCategory = UserDefaults.standard.array(forKey: "CompTBindingCategory") as? [String] ?? []
    var CTStartDates = UserDefaults.standard.array(forKey: "CompTStartDates") as? [Date] ?? []
    var compDate = UserDefaults.standard.array(forKey: "CompleteDates") as? [Date] ?? []
    
    // Customer Details
    var CTCustomerName = UserDefaults.standard.array(forKey: "CompT_CustomerName") as? [String] ?? []
    var CTCustomerAddress = UserDefaults.standard.array(forKey: "CompT_CustomerAddress") as? [String] ?? []
    var CTCustomerPhone = UserDefaults.standard.array(forKey: "CompT_CustomerPhone") as? [String] ?? []
    var CTCustomerArea = UserDefaults.standard.array(forKey: "CompT_CustomerArea") as? [String] ?? []

    
    var totalArea = UserDefaults.standard.array(forKey: "Total_Area") as? [Double] ?? []
    var totalPrice = UserDefaults.standard.array(forKey: "TotalPrice") as? [Double] ?? []
    var ceilingCategory = UserDefaults.standard.array(forKey: "CeilingCategory") as? [String] ?? []
    var hookCategory = UserDefaults.standard.array(forKey: "HookCategory") as? [String] ?? []
    var bindingCategory = UserDefaults.standard.array(forKey: "BindingCategory") as? [String] ?? []
    var startDate = UserDefaults.standard.array(forKey: "StartDates") as? [Date] ?? []
    var CName = UserDefaults.standard.array(forKey: "Name") as? [String] ?? []
    var CAddress = UserDefaults.standard.array(forKey: "Address") as? [String] ?? []
    var CPhoneNumer = UserDefaults.standard.array(forKey: "PhoneNumber") as? [String] ?? []
    var CArea = UserDefaults.standard.array(forKey: "Area") as? [String] ?? []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        view.addGestureRecognizer(tapGesture)
        
        setupUI()
        setupDatePicker()
        loadProjectData()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        // Logo Image
        let logoImageView = UIImageView()
        logoImageView.image = UIImage(named: "Logo")
        logoImageView.contentMode = .scaleAspectFit
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(logoImageView)
        
        // Scroll View Setup
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        NSLayoutConstraint.activate([
            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -20),
            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 100),
            logoImageView.heightAnchor.constraint(equalToConstant: 100),
            
            scrollView.topAnchor.constraint(equalTo: logoImageView.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
    }
    
    private func setupDatePicker() {
        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .inline
        datePicker.addTarget(self, action: #selector(dateChanged(_:)), for: .valueChanged)
        txtC.inputView = datePicker
        txtC.delegate = self
    }
    private func loadProjectData() {
        let index = tempIndex ?? 0 // fallback index
        
       
        let isDummy = totalArea.isEmpty || totalPrice.isEmpty || CName.isEmpty
        
        // Main Container
        let mainView = UIView()
        mainView.backgroundColor = .mainTop
        mainView.layer.masksToBounds = true
        mainView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(mainView)

        // Sub Container
        let subView = UIView()
        subView.backgroundColor = .white
        subView.layer.cornerRadius = 30
        subView.layer.masksToBounds = true
        subView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(subView)

        NSLayoutConstraint.activate([
            mainView.topAnchor.constraint(equalTo: contentView.topAnchor),
            mainView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            mainView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            mainView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 50),

            subView.topAnchor.constraint(equalTo: mainView.topAnchor, constant: 80),
            subView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            subView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            subView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -100)
        ])
        
        // Heading
        let heading = createHeadingLabel(text: "Project Detail")
        contentView.addSubview(heading)
        NSLayoutConstraint.activate([
            heading.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            heading.centerXAnchor.constraint(equalTo: contentView.centerXAnchor)
        ])

        // Customer Name Display
        let customerDisplayLabel = UILabel()
        customerDisplayLabel.text = isDummy ? "Customer Name" : CName[index]
        customerDisplayLabel.textColor = .darkGray
        customerDisplayLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        customerDisplayLabel.textAlignment = .center
        customerDisplayLabel.numberOfLines = 0
        customerDisplayLabel.translatesAutoresizingMaskIntoConstraints = false
        subView.addSubview(customerDisplayLabel)

        NSLayoutConstraint.activate([
            customerDisplayLabel.topAnchor.constraint(equalTo: subView.topAnchor, constant: 20),
            customerDisplayLabel.leadingAnchor.constraint(equalTo: subView.leadingAnchor, constant: 20),
            customerDisplayLabel.trailingAnchor.constraint(equalTo: subView.trailingAnchor, constant: -20),
        ])

        var previousField: UIView? = customerDisplayLabel
        let spacing: CGFloat = 15
        
        func getVal<T>(_ array: [T], _ fallback: T) -> T {
            return (index < array.count) ? array[index] : fallback
        }
        let total = getVal(totalPrice, 0.0)
        let paid = total / 2
        let remaining = total - paid
        
        let fields = [
            ("Customer Name", getVal(CName, "Name")),
            ("Customer Address", getVal(CAddress, "Address")),
            ("Phone Number", getVal(CPhoneNumer, "03000000000")),
            ("Ceiling-Category", getVal(ceilingCategory, "POP")),
            ("Hook-Category", getVal(hookCategory, "Round")),
            ("Binding-Category", getVal(bindingCategory, "White Cement")),
            ("Start Date", {
                let formatter = DateFormatter()
                formatter.dateFormat = "dd-MM-yyyy"
                return formatter.string(from: getVal(startDate, Date()))
            }()),
            ("Total Area", "\(getVal(totalArea, 0.0)) ft²"),
            ("Total Amount", "\(total) Rs."),
            ("Paid Amount", "\(paid) Rs."),
            ("Remaining Amount", "\(remaining) Rs.")
        ]

        for (label, value) in fields {
            let field = createTextField(label: label, value: value)
            subView.addSubview(field)
            positionField(field, below: previousField, in: subView, topConstant: spacing)
            previousField = field
        }

        // Complete Date Field
        let completeDateField = createCompleteDateField()
        subView.addSubview(completeDateField)
        positionField(completeDateField, below: previousField, in: subView, topConstant: spacing)
        previousField = completeDateField

        // Buttons
        let saveButton = createButton(title: "Save", color: .SavedButton, action: #selector(Saved))
        let cancelButton = createButton(title: "Cancel", color: .AddButton, action: #selector(Back))
        subView.addSubview(saveButton)
        subView.addSubview(cancelButton)

        NSLayoutConstraint.activate([
            saveButton.leadingAnchor.constraint(equalTo: subView.leadingAnchor, constant: 20),
            saveButton.widthAnchor.constraint(equalToConstant: 130),
            saveButton.heightAnchor.constraint(equalToConstant: 55),
            saveButton.topAnchor.constraint(equalTo: previousField!.bottomAnchor, constant: 30),
            saveButton.bottomAnchor.constraint(equalTo: subView.bottomAnchor, constant: -20),
            
            cancelButton.trailingAnchor.constraint(equalTo: subView.trailingAnchor, constant: -20),
            cancelButton.widthAnchor.constraint(equalToConstant: 130),
            cancelButton.heightAnchor.constraint(equalToConstant: 55),
            cancelButton.centerYAnchor.constraint(equalTo: saveButton.centerYAnchor)
        ])
    }

    
    private func createHeadingLabel(text: String) -> UIView {
        let containerView = UIView()
        containerView.layer.cornerRadius = 15
        containerView.backgroundColor = .white
        containerView.translatesAutoresizingMaskIntoConstraints = false
        
        let label = UILabel()
        label.text = text
        label.textColor = .black
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(label)
        
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            containerView.heightAnchor.constraint(equalToConstant: 50),
            containerView.widthAnchor.constraint(equalToConstant: 180)
        ])
        
        return containerView
    }
    
    private func createTextField(label: String, value: String) -> UITextField {
        let textField = UITextField()
        textField.text = value
        textField.textColor = .black
        textField.backgroundColor = .TextField
        textField.layer.cornerRadius = 15
        textField.font = UIFont.systemFont(ofSize: 16)
        textField.textAlignment = .left
        textField.isUserInteractionEnabled = false
        
        let containerView = UIView(frame: CGRect(x: 0, y: -60, width: 220, height: 50))
        let labelView = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
        labelView.text = label
        labelView.textColor = .darkGray
        labelView.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        containerView.addSubview(labelView)
        
        textField.leftView = containerView
        textField.leftViewMode = .always
        textField.translatesAutoresizingMaskIntoConstraints = false
        
        return textField
    }
    
    private func createCompleteDateField() -> UITextField {
        txtC.placeholder = "Select a Date"
        txtC.textColor = .black
        txtC.backgroundColor = .TextField
        txtC.layer.cornerRadius = 15
        txtC.font = UIFont.systemFont(ofSize: 16)
        txtC.textAlignment = .left
        txtC.isUserInteractionEnabled = true
        
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 220, height: 50))
        let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
        label.text = "Complete Date"
        label.textColor = .darkGray
        label.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        containerView.addSubview(label)
        
        txtC.leftView = containerView
        txtC.leftViewMode = .always
        txtC.translatesAutoresizingMaskIntoConstraints = false
        
        return txtC
    }
    
    private func createButton(title: String, color: UIColor, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = color
        button.layer.cornerRadius = 18
        button.titleLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }
    
    private func positionField(_ field: UIView, below upperView: UIView?, in container: UIView, topConstant: CGFloat) {
        NSLayoutConstraint.activate([
            field.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 10),
            field.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -20),
            field.heightAnchor.constraint(equalToConstant: 60)
        ])
        
        if let upperView = upperView {
            field.topAnchor.constraint(equalTo: upperView.bottomAnchor, constant: topConstant).isActive = true
        } else {
            field.topAnchor.constraint(equalTo: container.topAnchor, constant: topConstant).isActive = true
        }
    }
    
    @objc func handleTap() {
        view.endEditing(true)
    }
    
    
    // Add fields
    
//        var remainingAmount = [Double]()
//        var paidAmount = UserDefaults.standard.array(forKey: "PaidAmount") as? [Double] ?? []
    
//        _ = [Double]()
//        _ = UserDefaults.standard.array(forKey: "PaidAmount") as? [Double] ?? []
    
//            ("Total Amount", "\(getVal(totalPrice, 0.0)) Rs."),
//            ("Paid Amount", "\(getVal(remainingAmount, 0.0)) Rs."),
//            ("Remaining Amount", "\(getVal(remainingAmount, 0.0)) Rs.")
    
    
//    @objc func Saved() {
//        if (txtC.text?.isEmpty ?? true) {
//            let alert = UIAlertController(title: "Missing Completion Date", message: "Please select a completion date.", preferredStyle: .alert)
//            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
//            present(alert, animated: false, completion: nil)
//            return
//        }
//
//        let alertController = UIAlertController(
//            title: "Saved Project",
//            message: "Are you sure you want to complete this task?",
//            preferredStyle: .alert
//        )
//
//        let noAction = UIAlertAction(title: "No", style: .cancel, handler: nil)
//
//        let yesAction = UIAlertAction(title: "Yes", style: .destructive) { [weak self] _ in
//            guard let self = self, let index = self.tempIndex, index < self.totalArea.count else { return }
//            
//            // Save to completed projects
//            let area = self.totalArea[index]
//            let price = self.totalPrice[index]
//            let ceiling = self.ceilingCategory[index]
//            let hook = self.hookCategory[index]
//            let binding = self.bindingCategory[index]
//            let startDate = self.startDate[index]
//            
//            // Append to completed projects arrays
//            CompT_Area.append(area)
//            CompTExpense.append(price)
//            CompTCeilingCategory.append(ceiling)
//            CompTHookCategory.append(hook)
//            CompTBindingCategory.append(binding)
//            CompTStartDates.append(startDate)
//            CompleteDates.append(self.completeDate ?? Date())
//            
//            CompTsaveSelection()
//            
//            // Remove from pending projects
//            self.totalArea.remove(at: index)
//            Total_Area.remove(at: index)
//            self.totalPrice.remove(at: index)
//            TotalPrice.remove(at: index)
//            self.ceilingCategory.remove(at: index)
//            selectedCeilingCategory.remove(at: index)
//            self.hookCategory.remove(at: index)
//            selectedHookCategory.remove(at: index)
//            self.bindingCategory.remove(at: index)
//            selectedBindingCategory.remove(at: index)
//            self.startDate.remove(at: index)
//            StartDates.remove(at: index)
//            
//            saveSelection()
//            
//            // Navigate back
//            let goBack = PendingProjectViewController()
//            goBack.modalPresentationStyle = .fullScreen
//            self.present(goBack, animated: false, completion: nil)
//        }
//
//        alertController.addAction(noAction)
//        alertController.addAction(yesAction)
//        present(alertController, animated: false, completion: nil)
//    }
    
    @objc func Saved() {
        guard completeDate != nil else {
            showAlert(title: "Missing Completion Date", message: "Please select a completion date.")
            return
        }
        
        let alertController = UIAlertController(
            title: "Complete Project",
            message: "Are you sure you want to mark this project as completed?",
            preferredStyle: .alert
        )
               
        
        // Add checkbox for payment clearance
        
        let containerView = UIView()
        containerView.translatesAutoresizingMaskIntoConstraints = false
        
        // Create checkbox button
        let checkbox = UIButton(type: .custom)
        checkbox.translatesAutoresizingMaskIntoConstraints = false
        checkbox.setImage(UIImage(systemName: "square"), for: .normal)
        checkbox.setImage(UIImage(systemName: "checkmark.square.fill"), for: .selected)
        checkbox.tintColor = .systemBlue
        checkbox.addTarget(self, action: #selector(checkboxTapped(_:)), for: .touchUpInside)
        
//        // Create label
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "I confirm all payments have been cleared"
        label.font = UIFont.systemFont(ofSize: 11)
        label.numberOfLines = 0
        
        let total = totalPrice[tempIndex ?? 0]
        let paid = total / 2
        let remaining = total - paid

        let remainingLabel = UILabel()
        remainingLabel.translatesAutoresizingMaskIntoConstraints = false
        remainingLabel.text = "Remaining amount: Rs. \(remaining)" // Update with actual amount
        remainingLabel.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        remainingLabel.textColor = .darkGray
        
        // Stack view for better alignment
        let stackView = UIStackView(arrangedSubviews: [checkbox, label])
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 8
        stackView.alignment = .center
        
        // Main stack
        let mainStack = UIStackView(arrangedSubviews: [stackView, remainingLabel])
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        mainStack.axis = .vertical
        mainStack.spacing = 8
        
        containerView.addSubview(mainStack)
        
        // Constraints
        NSLayoutConstraint.activate([
            mainStack.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            mainStack.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            mainStack.topAnchor.constraint(equalTo: containerView.topAnchor),
            mainStack.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            containerView.heightAnchor.constraint(equalToConstant: 60)
        ])
        
        // Add container to alert
        alertController.view.addSubview(containerView)
        
        NSLayoutConstraint.activate([
            containerView.leadingAnchor.constraint(equalTo: alertController.view.leadingAnchor, constant: 20),
            containerView.trailingAnchor.constraint(equalTo: alertController.view.trailingAnchor, constant: -20),
            containerView.bottomAnchor.constraint(equalTo: alertController.view.bottomAnchor, constant: -60),
            containerView.topAnchor.constraint(equalTo: alertController.view.topAnchor, constant: 80)
        ])
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        let completeAction = UIAlertAction(title: "Complete", style: .destructive) { [weak self] _ in
            self?.completeCurrentProject()
        }
        
        // Initially disable Complete button
        completeAction.isEnabled = false
        self.completeAction = completeAction
        
        alertController.addAction(cancelAction)
        alertController.addAction(completeAction)
        
        self.checkbox = checkbox
        
        present(alertController, animated: true)
    }
    
//    @objc private func paymentCheckboxChanged(_ sender: UISwitch) {
//        completeAction?.isEnabled = sender.isOn
//    }
        
    @objc private func checkboxTapped(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        completeAction?.isEnabled = sender.isSelected
    }

    
    private var completeAction: UIAlertAction?
    private weak var checkbox: UIButton?
    
    private func completeCurrentProject() {
        print("tempIndex \(String(describing: tempIndex))")
        guard let index = tempIndex,
//              print("Index \(index)"),
              index < totalArea.count,
              index < CName.count,
              let completeDate = completeDate else {
            showAlert(title: "Error", message: "Could not complete project. Invalid data.")
            return
        }
        
        // 1. Save to completed projects
        var completedProjects = UserDefaults.standard.array(forKey: "CompletedProjects") ?? []
        let projectData: [String: Any] = [
            "name": CName[index],
            "address": CAddress[index],
            "phone": CPhoneNumer[index],
            "area": totalArea[index],
            "price": totalPrice[index],
            "ceiling": ceilingCategory[index],
            "hook": hookCategory[index],
            "binding": bindingCategory[index],
            "startDate": startDate[index],
            "completeDate": completeDate
        ]
        
        completedProjects.append(projectData)
        UserDefaults.standard.set(completedProjects, forKey: "CompletedProjects")
        
        // Append to completed projects arrays
        CTArea.append(totalArea[index])
        CTExpense.append(totalPrice[index])
        CTCeilingCategory.append(ceilingCategory[index])
        CTHookCategory.append(hookCategory[index])
        CTBindingCategory.append(bindingCategory[index])
        CTStartDates.append(startDate[index])
        compDate.append(completeDate)
        CTCustomerName.append(CName[index])
        CTCustomerAddress.append(CAddress[index])
        CTCustomerPhone.append(CPhoneNumer[index])
        CTCustomerArea.append("\(CArea[index])")

        // Save to UserDefaults
        UserDefaults.standard.set(CTArea, forKey: "CompT_Area")
        UserDefaults.standard.set(CTExpense, forKey: "CompTExpense")
        UserDefaults.standard.set(CTCeilingCategory, forKey: "CompTCeilingCategory")
        UserDefaults.standard.set(CTHookCategory, forKey: "CompTHookCategory")
        UserDefaults.standard.set(CTBindingCategory, forKey: "CompTBindingCategory")
        UserDefaults.standard.set(CTStartDates, forKey: "CompTStartDates")
        UserDefaults.standard.set(compDate, forKey: "CompleteDates")
        UserDefaults.standard.set(CTCustomerName, forKey: "CompT_CustomerName")
        UserDefaults.standard.set(CTCustomerAddress, forKey: "CompT_CustomerAddress")
        UserDefaults.standard.set(CTCustomerPhone, forKey: "CompT_CustomerPhone")
        UserDefaults.standard.set(CTCustomerArea, forKey: "CompT_CustomerArea")
                
        receiptVC.name = CName[index]
        receiptVC.address = CAddress[index]
        receiptVC.PNumber = CPhoneNumer[index]
        receiptVC.ceiling = ceilingCategory[index]
        receiptVC.area = totalArea[index]
        receiptVC.Total_Price = totalPrice[index]
        receiptVC.StDate = startDate[index]
        receiptVC.compDate = completeDate

        // Present the view controller
        receiptVC.modalPresentationStyle = .fullScreen
        present(receiptVC, animated: true)
        
        // 2. Remove from pending projects
        totalArea.remove(at: index)
        Total_Area.remove(at: index)
        totalPrice.remove(at: index)
        TotalPrice.remove(at: index)
        ceilingCategory.remove(at: index)
        selectedCeilingCategory.remove(at: index)
        hookCategory.remove(at: index)
        selectedHookCategory.remove(at: index)
        bindingCategory.remove(at: index)
        selectedBindingCategory.remove(at: index)
        startDate.remove(at: index)
        StartDates.remove(at: index)
        CName.remove(at: index)
        Name.remove(at: index)
        CAddress.remove(at: index)
        Address.remove(at: index)
        CPhoneNumer.remove(at: index)
        PhoneNumer.remove(at: index)
        CArea.remove(at: index)
        Area.remove(at: index)
        
        // 3. Update UserDefaults
        saveSelection()
//        UserDefaults.standard.set(CName, forKey: "Name")
//        UserDefaults.standard.set(CAddress, forKey: "Address")
//        UserDefaults.standard.set(CPhoneNumer, forKey: "PhoneNumber")
//        UserDefaults.standard.set(totalArea, forKey: "Total_Area")
//        UserDefaults.standard.set(totalPrice, forKey: "TotalPrice")
//        UserDefaults.standard.set(ceilingCategory, forKey: "CeilingCategory")
//        UserDefaults.standard.set(hookCategory, forKey: "HookCategory")
//        UserDefaults.standard.set(bindingCategory, forKey: "BindingCategory")
//        UserDefaults.standard.set(startDate, forKey: "StartDates")
//        UserDefaults.standard.set(CName, forKey: "Name")
//        UserDefaults.standard.array(forKey: "Address")
//        UserDefaults.standard.array(forKey: "PhoneNumber")
//        UserDefaults.standard.array(forKey: "Area")
        
        let nav = ProjectCompletionReceipt()
        nav.modalPresentationStyle = .fullScreen
        present(nav, animated: false, completion: nil)
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    @objc func Back() {
        let nav = PendingProjectViewController()
        nav.modalPresentationStyle = .fullScreen
        present(nav, animated: false, completion: nil)
    }
    
    @objc func dateChanged(_ sender: UIDatePicker) {
        completeDate = sender.date
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"
        txtC.text = formatter.string(from: sender.date)
        view.endEditing(true)
    }
}

extension Pending_Project_Detail: UITextFieldDelegate {
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        if textField == txtC && textField.text?.isEmpty == true {
            txtC.text = DateFormatter.localizedString(from: datePicker.date, dateStyle: .medium, timeStyle: .none)
        }
        return true
    }
}

//#Preview{
//    Pending_Project_Detail()
//}






//let containerView = UIView()
//containerView.translatesAutoresizingMaskIntoConstraints = false
//
//// Create checkbox button
//let checkboxButton = UIButton(type: .custom)
//checkboxButton.translatesAutoresizingMaskIntoConstraints = false
//checkboxButton.setImage(UIImage(systemName: "square"), for: .normal)
//checkboxButton.setImage(UIImage(systemName: "checkmark.square.fill"), for: .selected)
//checkboxButton.tintColor = .systemBlue
//checkboxButton.addTarget(self, action: #selector(checkboxTapped(_:)), for: .touchUpInside)
//
//// Create label
//let label = UILabel()
//label.translatesAutoresizingMaskIntoConstraints = false
//label.text = "I confirm all payments have been cleared"
//label.font = UIFont.systemFont(ofSize: 11)
//label.numberOfLines = 2
//
//// Add to container
//containerView.addSubview(checkboxButton)
//containerView.addSubview(label)
//
//// Set constraints
//NSLayoutConstraint.activate([
//    checkboxButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 15),
//    checkboxButton.topAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -10),
//    checkboxButton.widthAnchor.constraint(equalToConstant: 24),
//    checkboxButton.heightAnchor.constraint(equalToConstant: 24),
//    
//    label.leadingAnchor.constraint(equalTo: checkboxButton.trailingAnchor, constant: 5),
//    label.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
//    label.centerYAnchor.constraint(equalTo: checkboxButton.centerYAnchor),
//    
//    containerView.heightAnchor.constraint(equalToConstant: 40)
//])
//
//// Set the custom view as the alert's message
//alertController.view.addSubview(containerView)

//NSLayoutConstraint.activate([
//    containerView.leadingAnchor.constraint(equalTo: alertController.view.leadingAnchor, constant: 20),
//    containerView.trailingAnchor.constraint(equalTo: alertController.view.trailingAnchor, constant: -20),
//    containerView.bottomAnchor.constraint(equalTo: alertController.view.bottomAnchor, constant: -60),
//    containerView.topAnchor.constraint(equalTo: alertController.view.topAnchor, constant: 60)
//])

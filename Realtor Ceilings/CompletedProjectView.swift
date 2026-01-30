import UIKit

class CompletedProjectViewController: UIViewController, UIGestureRecognizerDelegate {
//    var CompTIndex: Int = 0
    
    enum DateFilterType {
        case week
        case month
        case custom(startDate: Date, endDate: Date)
    }
    
    // MARK: - Properties
    let doneButton = UIButton(type: .system)
    var viewHeightConstraint: NSLayoutConstraint?
    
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
    
    var filteredDates: [Date] = []
    let filterIcon = UIButton(type: .system)
    let filterPopupView = FilterPopupView()
    let filterSegment = UISegmentedControl(items: ["Last 7 Days", "Last 30 Days", "Custom"])

    func saveSelection_CompProject() {

        UserDefaults.standard.set(CTArea, forKey: "CompT_Area")
        UserDefaults.standard.set(CTExpense, forKey: "CompTExpense")
        UserDefaults.standard.set(CTCeilingCategory, forKey: "CompTCeilingCategory")
        UserDefaults.standard.set(CTHookCategory, forKey: "CompTHookCategory")
        UserDefaults.standard.set(CTBindingCategory, forKey: "CompTBindingCategory")
        UserDefaults.standard.set(CTStartDates, forKey: "CompTStartDates")
        UserDefaults.standard.set(compDate, forKey: "CompleteDates")
        UserDefaults.standard.set(CTCustomerName, forKey: "CompT_CustomerName")
        UserDefaults.standard.set(CTCustomerAddress, forKey: "CompT_CustomerAddress")
        UserDefaults.standard.set(CTCustomerArea, forKey: "CompT_CustomerArea")
        UserDefaults.standard.set(CTCustomerPhone, forKey: "CompT_CustomerPhone")
    }
    
    // MARK: - View Container
    class CompletedProjectContainerView: UIView {
        
        weak var delegate: CompletedProjectViewController?
        
        override init(frame: CGRect) {
            super.init(frame: frame)
            setupView()
        }
        
        required init?(coder: NSCoder) {
            super.init(coder: coder)
            setupView()
        }
        
        private func setupView() {
            self.backgroundColor = .SavedProjectContainer
            self.layer.masksToBounds = true
        }
        
        func Heading() -> UIView {
            let containerView = UIView()
            containerView.layer.cornerRadius = 15
            containerView.backgroundColor = .white
            containerView.translatesAutoresizingMaskIntoConstraints = false
            
            let headtext = UILabel()
            headtext.text = "Closed Orders"
            headtext.textColor = .black
            headtext.font = UIFont.systemFont(ofSize: 22, weight: .bold)
            headtext.textAlignment = .center
            headtext.translatesAutoresizingMaskIntoConstraints = false
            containerView.addSubview(headtext)
            
            NSLayoutConstraint.activate([
                headtext.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
                headtext.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
                containerView.heightAnchor.constraint(equalToConstant: 55),
                containerView.widthAnchor.constraint(equalToConstant: 220)
            ])
            return containerView
        }
        
        func Blank_Screen() -> UIView {
            let MessageView = UIView()
            MessageView.layer.cornerRadius = 20
            MessageView.translatesAutoresizingMaskIntoConstraints = false
            MessageView.backgroundColor = .systemGray6
            
            let Msglabel = UILabel()
            Msglabel.text = " There is no Closed Order"
            Msglabel.textColor = .black
            Msglabel.font = UIFont.systemFont(ofSize: 23, weight: .semibold)
            Msglabel.textAlignment = .center
            Msglabel.translatesAutoresizingMaskIntoConstraints = false
            Msglabel.numberOfLines = 0
            MessageView.addSubview(Msglabel)
            
            NSLayoutConstraint.activate([
                Msglabel.centerXAnchor.constraint(equalTo: MessageView.centerXAnchor),
                Msglabel.centerYAnchor.constraint(equalTo: MessageView.centerYAnchor),
                Msglabel.leadingAnchor.constraint(equalTo: MessageView.leadingAnchor, constant: 16),
                Msglabel.trailingAnchor.constraint(equalTo: MessageView.trailingAnchor, constant: -16)
            ])
            return MessageView
        }
        
        func createProjectLabel(customerName: String, phone: String, address: String, area: String, index: Int) -> UIView {
            let containerView = UIView()
            containerView.layer.cornerRadius = 20
            containerView.translatesAutoresizingMaskIntoConstraints = false
            
            // Stack view for labels
            let stackView = UIStackView()
            stackView.axis = .vertical
            stackView.spacing = 4
            stackView.translatesAutoresizingMaskIntoConstraints = false
            
            // Name Label
            let nameLabel = UILabel()
            nameLabel.text = customerName
            nameLabel.textColor = .black
            nameLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
            
            // Phone Label
            let phoneLabel = UILabel()
            phoneLabel.text = "📞 \(phone)"
            phoneLabel.textColor = .darkGray
            phoneLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
            
            // Address Label
            let addressLabel = UILabel()
            addressLabel.text = "📍 \(address)"
            addressLabel.textColor = .darkGray
            addressLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
            
            stackView.addArrangedSubview(nameLabel)
            stackView.addArrangedSubview(phoneLabel)
            stackView.addArrangedSubview(addressLabel)
            
            // Trash icon
            let trashImageView = UIImageView(image: UIImage(systemName: "trash"))
            trashImageView.tintColor = .black
            trashImageView.isUserInteractionEnabled = true
            trashImageView.translatesAutoresizingMaskIntoConstraints = false
            trashImageView.contentMode = .scaleAspectFit
            trashImageView.tag = index
            
            containerView.addSubview(stackView)
            containerView.addSubview(trashImageView)
            containerView.backgroundColor = .systemGray6
            
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(deleteTapped(_:)))
            trashImageView.addGestureRecognizer(tapGesture)
            
            NSLayoutConstraint.activate([
                stackView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
                stackView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
                stackView.trailingAnchor.constraint(equalTo: trashImageView.leadingAnchor, constant: -10),
                
                trashImageView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
                trashImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
                trashImageView.widthAnchor.constraint(equalToConstant: 24),
                trashImageView.heightAnchor.constraint(equalToConstant: 24),
                
                containerView.heightAnchor.constraint(equalToConstant: 120),
                containerView.widthAnchor.constraint(equalToConstant: 370)
            ])
            
            return containerView
        }
        
        @objc func deleteTapped(_ sender: UITapGestureRecognizer) {
            guard let trashImageView = sender.view as? UIImageView else { return }
            let indexToDelete = trashImageView.tag
            delegate?.deleteItem(at: indexToDelete)
        }
    }
    
    func ResetValue(){
        CTExpense.removeAll()
        CTArea.removeAll()
        CTStartDates.removeAll()
        CTHookCategory.removeAll()
        CTBindingCategory.removeAll()
        CTCeilingCategory.removeAll()
        compDate.removeAll()
        CTCustomerName.removeAll()
        CTCustomerAddress.removeAll()
        CTCustomerPhone.removeAll()
        CTCustomerArea.removeAll()
        saveSelection_CompProject()
    }
    
    // MARK: - View Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
//        ResetValue()
        setupUI()
        loadProjects()
    }
    
    private func loadProjects() {
        view.backgroundColor = .white
        
        // Logo Image
        let logoImageView = UIImageView()
        logoImageView.image = UIImage(named: "Logo")
        logoImageView.contentMode = .scaleAspectFit
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(logoImageView)
        
        NSLayoutConstraint.activate([
            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -20),
            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 100),
            logoImageView.heightAnchor.constraint(equalToConstant: 100)
        ])
        
        // Back Button
        let backButton = UIButton(type: .system)
        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        backButton.configuration = UIButton.Configuration.plain()
        backButton.configuration?.imagePlacement = .leading
        backButton.configuration?.baseForegroundColor = .black
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        backButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backButton)
        
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15),
            backButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 10)
        ])
        
        // Container View
        let viewContainer = CompletedProjectContainerView()
        viewContainer.delegate = self
        viewContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(viewContainer)
        
        NSLayoutConstraint.activate([
            viewContainer.leftAnchor.constraint(equalTo: view.leftAnchor),
            viewContainer.rightAnchor.constraint(equalTo: view.rightAnchor),
            viewContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            viewContainer.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.857)
        ])
        
        // Heading
        let pageName = viewContainer.Heading()
        view.addSubview(pageName)
        
        NSLayoutConstraint.activate([
            pageName.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: -75),
            pageName.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -263)
        ])
        
        // Scroll View
        let ScrollView = UIScrollView()
        viewContainer.addSubview(ScrollView)
        ScrollView.translatesAutoresizingMaskIntoConstraints = false
        ScrollView.alwaysBounceVertical = true
        
        NSLayoutConstraint.activate([
            ScrollView.topAnchor.constraint(equalTo: pageName.bottomAnchor, constant: 0),
            ScrollView.leftAnchor.constraint(equalTo: viewContainer.leftAnchor),
            ScrollView.rightAnchor.constraint(equalTo: viewContainer.rightAnchor),
            ScrollView.bottomAnchor.constraint(equalTo: viewContainer.bottomAnchor),
            ScrollView.heightAnchor.constraint(equalTo: viewContainer.heightAnchor)
        ])
        
        // Load Projects
        if !CTCustomerName.isEmpty {
            for (index, name) in CTCustomerName.enumerated() {
                let phone = index < CTCustomerPhone.count ? CTCustomerPhone[index] : "N/A"
                let address = index < CTCustomerAddress.count ? CTCustomerAddress[index] : "Unknown"
                let area = index < CTCustomerArea.count ? CTCustomerArea[index] : "0"
                
                let projectLabel = viewContainer.createProjectLabel(
                    customerName: name,
                    phone: phone,
                    address: address,
                    area: area,
                    index: index
                )
                
                projectLabel.tag = index
                ScrollView.addSubview(projectLabel)
                
                NSLayoutConstraint.activate([
                    projectLabel.centerXAnchor.constraint(equalTo: ScrollView.centerXAnchor),
                    projectLabel.topAnchor.constraint(equalTo: ScrollView.topAnchor, constant: CGFloat(20 + (index * 140)))
                ])
                
                let tapGesture = UITapGestureRecognizer(target: self, action: #selector(SavedScreen(_:)))
                projectLabel.addGestureRecognizer(tapGesture)
            }
            
            if let lastSubview = ScrollView.subviews.last {
                lastSubview.bottomAnchor.constraint(equalTo: ScrollView.bottomAnchor, constant: -20).isActive = true
            }
        } else {
            let ShowMsg = viewContainer.Blank_Screen()
            view.addSubview(ShowMsg)
            
            NSLayoutConstraint.activate([
                ShowMsg.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                ShowMsg.centerYAnchor.constraint(equalTo: view.centerYAnchor),
                ShowMsg.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.85),
                ShowMsg.heightAnchor.constraint(equalToConstant: 70)
            ])
        }
        
        setupUI()
        setupTapGesture()
    }
    
    // MARK: - Actions
    @objc func SavedScreen(_ sender: UITapGestureRecognizer) {
        guard let tappedView = sender.view else { return }
        let tappedIndex = tappedView.tag
        
        guard tappedIndex < CTCustomerName.count else {
            return
        }
        
        let nav = Completed_Project_Detail()
        nav.CompTIndex = tappedIndex
        nav.modalPresentationStyle = .fullScreen
        self.present(nav, animated: false, completion: nil)
    }
    
    @objc func backButtonTapped() {
        let nav = HomePage()
        nav.modalPresentationStyle = .fullScreen
        self.present(nav, animated: false, completion: nil)
    }
    
    @objc func deleteItem(at index: Int) {
        let alertController = UIAlertController(
            title: "Delete Project",
            message: "Are You sure you want to delete?",
            preferredStyle: .alert
        )
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        let deleteAction = UIAlertAction(title: "Delete", style: .destructive) { [weak self] _ in
            guard let self = self, index < self.CTArea.count else { return }
            
            // Remove all related data
            self.CTArea.remove(at: index)
            self.CTExpense.remove(at: index)
            self.CTCeilingCategory.remove(at: index)
            self.CTHookCategory.remove(at: index)
            self.CTBindingCategory.remove(at: index)
            self.CTStartDates.remove(at: index)
            self.compDate.remove(at: index)
            self.CTCustomerName.remove(at: index)
            self.CTCustomerAddress.remove(at: index)
            self.CTCustomerPhone.remove(at: index)
            self.CTCustomerArea.remove(at: index)
            
            // Update UserDefaults
            saveSelection_CompProject()
//            UserDefaults.standard.set(self.CTArea, forKey: "CompT_Area")
//            UserDefaults.standard.set(self.CTExpense, forKey: "CompTExpense")
//            UserDefaults.standard.set(self.CTCeilingCategory, forKey: "CompTCeilingCategory")
//            UserDefaults.standard.set(self.CTHookCategory, forKey: "CompTHookCategory")
//            UserDefaults.standard.set(self.CTBindingCategory, forKey: "CompTBindingCategory")
//            UserDefaults.standard.set(self.CTStartDates, forKey: "CompTStartDates")
//            UserDefaults.standard.set(self.compDate, forKey: "CompleteDates")
//            UserDefaults.standard.set(self.CTCustomerName, forKey: "CompT_CustomerName")
//            UserDefaults.standard.set(self.CTCustomerAddress, forKey: "CompT_CustomerAddress")
//            UserDefaults.standard.set(self.CTCustomerPhone, forKey: "CompT_CustomerPhone")
//            UserDefaults.standard.set(self.CTCustomerArea, forKey: "CompT_CustomerArea")
//            
            
            // Refresh view
            self.view.subviews.forEach { $0.removeFromSuperview() }
            self.view.setNeedsLayout()
            self.view.layoutIfNeeded()
            self.viewDidLoad()
        }
        
        alertController.addAction(cancelAction)
        alertController.addAction(deleteAction)
        present(alertController, animated: true)
    }
    
    // MARK: - Filter Methods
    func showCustomFilterPopup() {
        filterPopupView.constraints.forEach { constraint in
            if constraint.firstAttribute == .height {
                constraint.constant = 430
            }
        }
        filterPopupView.datePicker.isHidden = false
        filterPopupView.isHidden = false
    }
    
    func setupUI() {
        doneButton.setTitle("Done", for: .normal)
        doneButton.addTarget(self, action: #selector(doneButtonTapped), for: .touchUpInside)
        doneButton.translatesAutoresizingMaskIntoConstraints = false
        filterPopupView.addSubview(doneButton)
        
        NSLayoutConstraint.activate([
            doneButton.centerXAnchor.constraint(equalTo: filterPopupView.centerXAnchor),
            doneButton.bottomAnchor.constraint(equalTo: filterPopupView.bottomAnchor, constant: -10)
        ])
        
        filterIcon.setImage(UIImage(systemName: "slider.horizontal.3"), for: .normal)
        filterIcon.addTarget(self, action: #selector(showFilterPopup), for: .touchUpInside)
        filterIcon.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(filterIcon)
        
        NSLayoutConstraint.activate([
            filterIcon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            filterIcon.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])

        viewHeightConstraint = filterPopupView.heightAnchor.constraint(equalToConstant: 150)
        viewHeightConstraint?.isActive = true
        
        filterPopupView.backgroundColor = .white
        filterPopupView.layer.cornerRadius = 10
        filterPopupView.translatesAutoresizingMaskIntoConstraints = false
        filterPopupView.isHidden = true
        view.addSubview(filterPopupView)

        NSLayoutConstraint.activate([
            filterPopupView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            filterPopupView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            filterPopupView.widthAnchor.constraint(equalToConstant: 280),
            filterPopupView.heightAnchor.constraint(equalToConstant: 150)
        ])

        filterSegment.selectedSegmentIndex = 0
        filterSegment.addTarget(self, action: #selector(filterChanged(_:)), for: .valueChanged)
        filterSegment.translatesAutoresizingMaskIntoConstraints = false
        filterPopupView.addSubview(filterSegment)

        NSLayoutConstraint.activate([
            filterSegment.centerXAnchor.constraint(equalTo: filterPopupView.centerXAnchor),
            filterSegment.centerYAnchor.constraint(equalTo: filterPopupView.topAnchor, constant: 30),
            filterSegment.heightAnchor.constraint(equalToConstant: 50),
            filterSegment.widthAnchor.constraint(equalToConstant: 280)
        ])
    }

    @objc func showFilterPopup() {
        filterPopupView.isHidden = false
        filterSegment.selectedSegmentIndex = 0
        filterPopupView.datePicker.isHidden = true
        filterPopupView.fromButton.isHidden = true
        filterPopupView.toButton.isHidden = true
        viewHeightConstraint?.constant = 150
    }
    
    func setupTapGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        tapGesture.delegate = self
        view.addGestureRecognizer(tapGesture)
    }

    @objc func handleTap(_ gesture: UITapGestureRecognizer) {
        if !filterPopupView.frame.contains(gesture.location(in: view)) && !filterPopupView.isHidden {
            filterPopupView.isHidden = true
        }
    }

    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        if let tappedView = touch.view {
            if tappedView.isDescendant(of: filterPopupView.datePicker) {
                return false
            }
        }
        return true
    }

    @objc func filterChanged(_ sender: UISegmentedControl) {
        switch sender.selectedSegmentIndex {
        case 0:
            filteredDates = filterData(by: .week)
            filterPopupView.datePicker.isHidden = true
            filterPopupView.fromButton.isHidden = true
            filterPopupView.toButton.isHidden = true
            viewHeightConstraint?.constant = 150
        case 1:
            filteredDates = filterData(by: .month)
            filterPopupView.datePicker.isHidden = true
            filterPopupView.fromButton.isHidden = true
            filterPopupView.toButton.isHidden = true
            viewHeightConstraint?.constant = 150
        case 2:
            showCustomFilterPopup()
            filterPopupView.fromButton.isHidden = false
            filterPopupView.toButton.isHidden = false
        default: break
        }
    }
    
    @objc func doneButtonTapped() {
        filterPopupView.isHidden = true
        let selectedSegmentIndex = filterSegment.selectedSegmentIndex

        switch selectedSegmentIndex {
        case 0:
            didApplyFilter(filterType: .week)
        case 1:
            didApplyFilter(filterType: .month)
        case 2:
            if let startDate = filterPopupView.startDate, let endDate = filterPopupView.endDate {
                didApplyFilter(filterType: .custom(startDate: startDate, endDate: endDate))
            }
        default: break
        }
    }

    func filterData(by filterType: DateFilterType) -> [Date] {
        let calendar = Calendar.current
        let now = Date()
        var startDate: Date?
        var endDate: Date?

        switch filterType {
        case .week:
            startDate = calendar.date(byAdding: .day, value: -7, to: now)
            endDate = now
        case .month:
            startDate = calendar.date(byAdding: .month, value: -1, to: now)
            endDate = now
        case .custom(let customStartDate, let customEndDate):
            startDate = customStartDate
            endDate = customEndDate
        }

        guard let startDate = startDate, let endDate = endDate else {
            return []
        }

        return compDate.filter { projectDate in
            return projectDate >= startDate && projectDate <= endDate
        }
    }
    
    func updateUIWithFilteredData() {
        let viewContainer = view.subviews.compactMap { $0 as? CompletedProjectContainerView }.first
        let ScrollView = viewContainer?.subviews.compactMap { $0 as? UIScrollView }.first
        ScrollView?.subviews.forEach { $0.removeFromSuperview() }

        let filteredIndices = filteredDates.compactMap { date in
            compDate.firstIndex(of: date)
        }

        if !filteredIndices.isEmpty {
            for (displayIndex, dataIndex) in filteredIndices.enumerated() {
                guard dataIndex < CTCustomerName.count else { continue }
                
                let name = CTCustomerName[dataIndex]
                let phone = dataIndex < CTCustomerPhone.count ? CTCustomerPhone[dataIndex] : "N/A"
                let address = dataIndex < CTCustomerAddress.count ? CTCustomerAddress[dataIndex] : "Unknown"
                let area = dataIndex < CTCustomerArea.count ? CTCustomerArea[dataIndex] : "0"
                
                let projectLabel = viewContainer!.createProjectLabel(
                    customerName: name,
                    phone: phone,
                    address: address,
                    area: area,
                    index: dataIndex
                )
                
                projectLabel.tag = dataIndex
                ScrollView?.addSubview(projectLabel)

                NSLayoutConstraint.activate([
                    projectLabel.centerXAnchor.constraint(equalTo: ScrollView!.centerXAnchor),
                    projectLabel.topAnchor.constraint(equalTo: ScrollView!.topAnchor, constant: CGFloat(20 + (displayIndex * 140)))
                ])

                let tapGesture = UITapGestureRecognizer(target: self, action: #selector(SavedScreen(_:)))
                projectLabel.addGestureRecognizer(tapGesture)
            }

            if let lastSubview = ScrollView?.subviews.last {
                lastSubview.bottomAnchor.constraint(equalTo: ScrollView!.bottomAnchor, constant: -20).isActive = true
            }
        } else {
            let alert = UIAlertController(title: "Not Found!", message: "No data found", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { [weak self] (_) in
                self?.refreshScreen()
            }))
            present(alert, animated: true)
        }
    }
    
    func refreshScreen() {
        view.subviews.forEach { $0.removeFromSuperview() }
        viewDidLoad()
    }
    
    func didApplyFilter(filterType: DateFilterType) {
        filteredDates = filterData(by: filterType)
        updateUIWithFilteredData()
        filterPopupView.isHidden = true
    }
}

#Preview {
    CompletedProjectViewController()
}





//import UIKit
//
//class CompletedProjectViewController: UIViewController, UIGestureRecognizerDelegate{
//    
//    enum DateFilterType {
//        case week
//        case month
//        case custom(startDate: Date, endDate: Date)
//    }
//    let doneButton = UIButton(type: .system)
//    var viewHeightConstraint: NSLayoutConstraint?
//    
//    var CTArea = UserDefaults.standard.array(forKey: "CompT_Area") as? [Double] ?? []
//    var CTExpense = UserDefaults.standard.array(forKey: "CompTExpense") as? [Double] ?? []
//    var CTCeilingCategory = UserDefaults.standard.array(forKey: "CompTCeilingCategory") as? [String] ?? []
//    var CTHookCategory = UserDefaults.standard.array(forKey: "CompTHookCategory") as? [String] ?? []
//    var CTBindingCategory = UserDefaults.standard.array(forKey: "CompTBindingCategory") as? [String] ?? []
//    var CTStartDates = UserDefaults.standard.array(forKey: "CompTStartDates") as? [Date] ?? []
//    var compDate = UserDefaults.standard.array(forKey: "CompleteDates") as? [Date] ?? []
//
//
//    
//    var filteredDates: [Date] = []
//    let filterIcon = UIButton(type: .system)
//    let filterPopupView = FilterPopupView() // Your popup view
//    let filterSegment = UISegmentedControl(items: ["Last 7 Days", "Last 30 Days", "Custom"])
//
//    
//    class CompletedProjectContainerView: UIView {
//        
//        weak var delegate: CompletedProjectViewController?
//        override init(frame: CGRect) {
//            super.init(frame: frame)
//            setupView()
//        }
//        required init?(coder: NSCoder) {
//            super.init(coder: coder)
//            setupView()
//        }
//        private func setupView() {
//            self.backgroundColor = .SavedProjectContainer
//            self.layer.masksToBounds = true
//        }
//        func Heading() -> UIView {
//            let containerView = UIView()
//            containerView.layer.cornerRadius = 15
//            containerView.backgroundColor = .white
//            containerView.translatesAutoresizingMaskIntoConstraints = false
//            let headtext = UILabel()
//            headtext.text = "Closed Orders"
//            headtext.textColor = .black
//            headtext.font = UIFont.systemFont(ofSize: 22, weight: .bold)
//            headtext.textAlignment = .center
//            headtext.translatesAutoresizingMaskIntoConstraints = false
//            containerView.addSubview(headtext)
//            NSLayoutConstraint.activate([
//                headtext.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
//                headtext.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
//                containerView.heightAnchor.constraint(equalToConstant: 55),
//                containerView.widthAnchor.constraint(equalToConstant: 220)
//            ])
//            return containerView
//        }
//        func Blank_Screen() -> UIView {
//            
//            let MessageView = UIView()
//            MessageView.layer.cornerRadius = 20
//            MessageView.translatesAutoresizingMaskIntoConstraints = false
//            MessageView.backgroundColor = .systemGray6
//            let Msglabel = UILabel()
//            Msglabel.text = " There is no Closed Order"
//            Msglabel.textColor = .black
//            Msglabel.font = UIFont.systemFont(ofSize: 23, weight: .semibold)
//            Msglabel.textAlignment = .center
//            Msglabel.translatesAutoresizingMaskIntoConstraints = false
//            Msglabel.numberOfLines = 0
//            MessageView.addSubview(Msglabel)
//            NSLayoutConstraint.activate([
//                Msglabel.centerXAnchor.constraint(equalTo: MessageView.centerXAnchor),
//                Msglabel.centerYAnchor.constraint(equalTo: MessageView.centerYAnchor),
//                Msglabel.leadingAnchor.constraint(equalTo: MessageView.leadingAnchor, constant: 16),
//                Msglabel.trailingAnchor.constraint(equalTo: MessageView.trailingAnchor, constant: -16)
//            ])
//            return MessageView
//        }
//        
//        func createProjectLabel(Project: String, area: Double, index: Int) -> UIView {
//            let containerView = UIView()
//            containerView.layer.cornerRadius = 20
//            containerView.translatesAutoresizingMaskIntoConstraints = false
//            let lbl = UILabel()
//            lbl.text = "  \(Project)   |    \(area) ft²  "
//            lbl.textColor = .black
//            lbl.font = UIFont.systemFont(ofSize: 23, weight: .semibold)
//            lbl.textAlignment = .left
//            lbl.translatesAutoresizingMaskIntoConstraints = false
//            let trashImageView = UIImageView(image: UIImage(systemName: "trash"))
//            trashImageView.tintColor = .black
//            trashImageView.isUserInteractionEnabled = true
//            trashImageView.translatesAutoresizingMaskIntoConstraints = false
//            trashImageView.contentMode = .scaleAspectFit
//            trashImageView.tag = index
//            containerView.addSubview(lbl)
//            containerView.addSubview(trashImageView)
//            containerView.backgroundColor = .systemGray6
//            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(deleteTapped(_:)))
//            trashImageView.addGestureRecognizer(tapGesture)
//            NSLayoutConstraint.activate([
//                lbl.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
//                lbl.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
//                trashImageView.leadingAnchor.constraint(equalTo: lbl.trailingAnchor, constant: 10),
//                trashImageView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
//                trashImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
//                trashImageView.widthAnchor.constraint(equalToConstant: 24),
//                trashImageView.heightAnchor.constraint(equalToConstant: 24),
//                containerView.heightAnchor.constraint(equalToConstant: 100),
//                containerView.widthAnchor.constraint(equalToConstant: 370)
//            ])
//            
//            return containerView
//        }
//        @objc func deleteTapped(_ sender: UITapGestureRecognizer) {
//            guard let trashImageView = sender.view as? UIImageView else { return }
//            let indexToDelete = trashImageView.tag
//            print(trashImageView.tag)
//            delegate?.deleteItem(at: indexToDelete)
//        }
//    }
//    func ResetValue(){
//        print(CompleteDates)
//        CompTExpense.removeAll()
//        CompT_Area.removeAll()
//        CompTStartDates.removeAll()
//        CompTHookCategory.removeAll()
//        CompTBindingCategory.removeAll()
//        CompTCeilingCategory.removeAll()
//        CompleteDates.removeAll()
//        CompTsaveSelection()
//        print(CompleteDates)
//    }
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        view.backgroundColor = .white
//        let logoImageView = UIImageView()
//        logoImageView.image = UIImage(named: "Logo")
//        logoImageView.contentMode = .scaleAspectFit
//        logoImageView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(logoImageView)
//                
//        NSLayoutConstraint.activate([
//            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -20),
//            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            logoImageView.widthAnchor.constraint(equalToConstant: 100),
//            logoImageView.heightAnchor.constraint(equalToConstant: 100)
//        ])
//        
//        let backButton = UIButton(type: .system)
//        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
//        backButton.configuration = UIButton.Configuration.plain()
//        backButton.configuration?.imagePlacement = .leading
//        backButton.configuration?.baseForegroundColor = .black
//        
//        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
//        backButton.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(backButton)
//        
//        NSLayoutConstraint.activate([
//            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15),
//            backButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 10)
//        ])
//        
//        let viewContainer = CompletedProjectContainerView()
//        viewContainer.delegate = self
//        viewContainer.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(viewContainer)
//        
//        NSLayoutConstraint.activate([
//            viewContainer.leftAnchor.constraint(equalTo: view.leftAnchor),
//            viewContainer.rightAnchor.constraint(equalTo: view.rightAnchor),
//            viewContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//            viewContainer.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.857)
//        ])
//        let pageName = viewContainer.Heading()
//        view.addSubview(pageName)
//        
//        NSLayoutConstraint.activate([
//            pageName.centerXAnchor.constraint(equalTo: view.centerXAnchor, constant: -75),
//            pageName.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -263)
//        ])
//        
//        let ScrollView = UIScrollView()
//        viewContainer.addSubview(ScrollView)
//        ScrollView.translatesAutoresizingMaskIntoConstraints = false
//        ScrollView.alwaysBounceVertical = true
//        NSLayoutConstraint.activate([
//            ScrollView.topAnchor.constraint(equalTo: pageName.bottomAnchor, constant: 0),
//            ScrollView.leftAnchor.constraint(equalTo: viewContainer.leftAnchor),
//            ScrollView.rightAnchor.constraint(equalTo: viewContainer.rightAnchor),
//            ScrollView.bottomAnchor.constraint(equalTo: viewContainer.bottomAnchor),
//            ScrollView.heightAnchor.constraint(equalTo: viewContainer.heightAnchor)
//        ])
//
//        
//        let CompTArea = UserDefaults.standard.array(forKey: "CompT_Area") as? [Double] ?? []
//        if !CompTArea.isEmpty {
//            for (index, area) in CompTArea.enumerated() {
//                let projectLabel1 = viewContainer.createProjectLabel(Project: "Project \(index + 1)", area: area, index: index)
//                projectLabel1.tag = index
//                ScrollView.addSubview(projectLabel1)
//                
//                NSLayoutConstraint.activate([
//                    projectLabel1.centerXAnchor.constraint(equalTo: ScrollView.centerXAnchor),
//                    projectLabel1.centerYAnchor.constraint(equalTo: ScrollView.centerYAnchor, constant: CGFloat(-300 + (index * 130)))
//                ])
//                
//                let tapGesture1 = UITapGestureRecognizer(target: self, action: #selector(SavedScreen(_:)))
//                projectLabel1.addGestureRecognizer(tapGesture1)
//            }
//            
//            if let lastSubview = ScrollView.subviews.last{
//                lastSubview.bottomAnchor.constraint(equalTo: ScrollView.bottomAnchor, constant: -80).isActive = true
//            }
//        }
//        else{
//            let ShowMsg = viewContainer.Blank_Screen()
//            view.addSubview(ShowMsg)
//            NSLayoutConstraint.activate([
//                ShowMsg.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//                ShowMsg.centerYAnchor.constraint(equalTo: view.centerYAnchor),
//                ShowMsg.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.85),
//                ShowMsg.heightAnchor.constraint(equalToConstant: 70)
//            ])
//        }        
//        setupUI()
//        setupTapGesture()
//        
//        func mesage(){
//            let ShowMsg = viewContainer.Blank_Screen()
////            if viewContainer!
//            view.addSubview(ShowMsg)
//            NSLayoutConstraint.activate([
//                ShowMsg.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//                ShowMsg.centerYAnchor.constraint(equalTo: view.centerYAnchor),
//                ShowMsg.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.85),
//                ShowMsg.heightAnchor.constraint(equalToConstant: 70)
//            ])
//        }
//    }
//    @objc func SavedScreen(_ sender: UITapGestureRecognizer) {
//        guard let tappedView = sender.view else { return }
//        let tappedIndex = tappedView.tag
//        guard tappedIndex < CTArea.count else {
//            return
//        }
//        
//        let nav = Completed_Project_Detail()
//        nav.CompTIndex = tappedIndex
//        nav.modalPresentationStyle = .fullScreen
//        self.present(nav, animated: false, completion: nil)
//    }
//    @objc func backButtonTapped() {
//        let nav = HomePage()
//        nav.modalPresentationStyle = .fullScreen
//        self.present(nav, animated: false, completion: nil)
//    }
//    @objc func deleteItem(at index: Int){
//        let alertController = UIAlertController(title: "Delete Project", message: "Are You sure you want to delete?", preferredStyle: .alert)
//        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
//        let deletAction = UIAlertAction(title: "Delete", style: .destructive){ [weak self] _ in
//            guard let self = self, index < self.CTArea.count else { return }
//            self.CTArea.remove(at: index)
//            CompT_Area.remove(at: index)
//            
//            if index < self.CTExpense.count {
//                self.CTExpense.remove(at: index)
//                CompTExpense.remove(at: index)
//            }
//            if index < self.CTCeilingCategory.count {
//                self.CTCeilingCategory.remove(at: index)
//                CompTCeilingCategory.remove(at: index)
//            }
//            if index <  self.CTHookCategory.count {
//                self.CTHookCategory.remove(at: index)
//                CompTHookCategory.remove(at: index)
//            }
//            if index < self.CTBindingCategory.count {
//                self.CTBindingCategory.remove(at: index)
//                CompTBindingCategory.remove(at: index)
//            }
//            if index < self.CTStartDates.count {
//                self.CTStartDates.remove(at: index)
//                CompTStartDates.remove(at: index)
//            }
//            if index < self.compDate.count {
//                self.compDate.remove(at: index)
//                CompleteDates.remove(at: index)
//            }
//            
//            CompTsaveSelection()
//            
//            view.subviews.forEach { $0.removeFromSuperview() }
//            view.setNeedsLayout()
//            view.layoutIfNeeded()
//            viewDidLoad()
//        }
//        alertController.addAction(cancelAction)
//        alertController.addAction(deletAction)
//        self.present(alertController, animated: false, completion: nil)
//    }
//    
//    func showCustomFilterPopup() {
//        filterPopupView.constraints.forEach { constraint in
//            if constraint.firstAttribute == .height {
//                constraint.constant = 430
//            }
//        }
//        filterPopupView.datePicker.isHidden = false
//        filterPopupView.isHidden = false
//    }
//    
//    func setupUI() {
//        
//        doneButton.setTitle("Done", for: .normal)
//        doneButton.addTarget(self, action: #selector(doneButtonTapped), for: .touchUpInside)
//        doneButton.translatesAutoresizingMaskIntoConstraints = false
//        filterPopupView.addSubview(doneButton)
//        doneButton.setTitle("Done", for: .normal)
//        
//        NSLayoutConstraint.activate([            doneButton.centerXAnchor.constraint(equalTo: filterPopupView.centerXAnchor),
//            doneButton.bottomAnchor.constraint(equalTo: filterPopupView.bottomAnchor, constant: -10)
//        ])
//        
//        filterIcon.setImage(UIImage(systemName: "slider.horizontal.3"), for: .normal)
//        filterIcon.addTarget(self, action: #selector(showFilterPopup), for: .touchUpInside)
//        filterIcon.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(filterIcon)
//        
//        NSLayoutConstraint.activate([
//            filterIcon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
//            filterIcon.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
//        ])
//
//        viewHeightConstraint = filterPopupView.heightAnchor.constraint(equalToConstant: 150)
//        viewHeightConstraint?.isActive = true
//        
//        filterPopupView.backgroundColor = .white
//        filterPopupView.layer.cornerRadius = 10
//        filterPopupView.translatesAutoresizingMaskIntoConstraints = false
//        filterPopupView.isHidden = true
//        view.addSubview(filterPopupView)
//
//        NSLayoutConstraint.activate([
//            filterPopupView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            filterPopupView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
//            filterPopupView.widthAnchor.constraint(equalToConstant: 280),
//            filterPopupView.heightAnchor.constraint(equalToConstant: 150)
//        ])
//
//        filterSegment.selectedSegmentIndex = 0
//        filterSegment.addTarget(self, action: #selector(filterChanged(_:)), for: .valueChanged)
//        filterSegment.translatesAutoresizingMaskIntoConstraints = false
//        filterPopupView.addSubview(filterSegment)
//
//        NSLayoutConstraint.activate([
//            filterSegment.centerXAnchor.constraint(equalTo: filterPopupView.centerXAnchor),
//            filterSegment.centerYAnchor.constraint(equalTo: filterPopupView.topAnchor, constant: 30),
//            filterSegment.heightAnchor.constraint(equalToConstant: 50),
//            filterSegment.widthAnchor.constraint(equalToConstant: 280)
//        ])
//    }
//
//    @objc func showFilterPopup() {
//        
//        filterPopupView.isHidden = false
//        filterSegment.selectedSegmentIndex = 0
//        filterPopupView.datePicker.isHidden = true
//        filterPopupView.fromButton.isHidden = true
//        filterPopupView.toButton.isHidden = true
//        viewHeightConstraint?.constant = 150
//    }
//    
//    var isDatePickerActive = false
//    
//    func setupTapGesture() {
//        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
//        tapGesture.delegate = self
//    view.addGestureRecognizer(tapGesture)
//    }
//
//    @objc func handleTap(_ gesture: UITapGestureRecognizer) {
//        if !filterPopupView.frame.contains(gesture.location(in: view)) && !filterPopupView.isHidden {
//            filterPopupView.isHidden = true
//        }
//    }
//
//    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
//        if let tappedView = touch.view {
//            print("Tapped View: \(tappedView)")
//            if tappedView.isDescendant(of: filterPopupView.datePicker) {
//                print("Date Picker tapped, returning false")
//                return false
//            }
//        }
//        return true
//    }
//
//    @objc func filterChanged(_ sender: UISegmentedControl) {
//        
//        switch sender.selectedSegmentIndex {
//        case 0:
//            filteredDates = filterData(by: .week)
//            filterPopupView.datePicker.isHidden = true
//            filterPopupView.fromButton.isHidden = true
//            filterPopupView.toButton.isHidden = true
//            viewHeightConstraint?.constant = 150
//        case 1:
//            filteredDates = filterData(by: .month)
//            filterPopupView.datePicker.isHidden = true
//            filterPopupView.fromButton.isHidden = true
//            filterPopupView.toButton.isHidden = true
//            viewHeightConstraint?.constant = 150
//        case 2:
//            showCustomFilterPopup()
//            filterPopupView.fromButton.isHidden = false
//            filterPopupView.toButton.isHidden = false
//        default:
//            break
//        }
//    }
//    
//    @objc func doneButtonTapped() {
//        filterPopupView.isHidden = true
//
//        let selectedSegmentIndex = filterSegment.selectedSegmentIndex
//
//        switch selectedSegmentIndex {
//        case 0:
//            didApplyFilter(filterType: .week)
//        case 1:
//            didApplyFilter(filterType: .month)
//        case 2:
//            if let startDate = filterPopupView.startDate, let endDate = filterPopupView.endDate {
//                didApplyFilter(filterType: .custom(startDate: startDate, endDate: endDate))
//            } else {
//                print("Invalid start or end date")
//            }
//        default:
//            break
//        }
//    }
//
//    func filterData(by filterType: DateFilterType) -> [Date] {
//        let calendar = Calendar.current
//        let now = Date()
//        var startDate: Date?
//        var endDate: Date?
//
//        switch filterType {
//        case .week:
//            startDate = calendar.date(byAdding: .day, value: -7, to: now)
//            endDate = now
//        case .month:
//            startDate = calendar.date(byAdding: .month, value: -1, to: now)
//            endDate = now
//        case .custom(let customStartDate, let customEndDate):
//            startDate = customStartDate
//            endDate = customEndDate
//        }
//
//        guard let startDate = startDate, let endDate = endDate else {
//            return []
//        }
//
//        return compDate.filter { projectDate in
//            return projectDate >= startDate && projectDate <= endDate
//        }
//    }
//    
//    func updateUIWithFilteredData() {
//        
//        let viewContainer = view.subviews.compactMap { $0 as? CompletedProjectContainerView }.first
//        let ScrollView = viewContainer?.subviews.compactMap { $0 as? UIScrollView }.first
//        ScrollView?.subviews.forEach { $0.removeFromSuperview() }
//
//        let totalArea = UserDefaults.standard.array(forKey: "CompT_Area") as? [Double] ?? []
//        let filteredArea: [Double] = filteredDates.compactMap { date in
//            if let index = compDate.firstIndex(of: date), index < totalArea.count {
//                return totalArea[index]
//            }
//            return nil
//        }
//        
//        if !filteredArea.isEmpty {
//            for (index, area) in filteredArea.enumerated() {
//                let projectLabel1 = viewContainer!.createProjectLabel(Project: "Project \(index + 1)", area: area, index: index)
//                projectLabel1.tag = index
//                ScrollView?.addSubview(projectLabel1)
//
//                NSLayoutConstraint.activate([
//                    projectLabel1.centerXAnchor.constraint(equalTo: ScrollView!.centerXAnchor),
//                    projectLabel1.centerYAnchor.constraint(equalTo: ScrollView!.centerYAnchor, constant: CGFloat(-300 + (index * 130)))
//                ])
//
//                let tapGesture1 = UITapGestureRecognizer(target: self, action: #selector(SavedScreen(_:)))
//                projectLabel1.addGestureRecognizer(tapGesture1)
//            }
//
//            if let lastSubview = ScrollView?.subviews.last {
//                lastSubview.bottomAnchor.constraint(equalTo: ScrollView!.bottomAnchor, constant: -80).isActive = true
//            }
//        } else {
//            let alert = UIAlertController(title: "Not Found!", message: "No data found", preferredStyle: .alert)
//            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { [weak self] (_) in
//                self?.refreshScreen()
//            }))
//            self.present(alert, animated: true, completion: nil)
//        }
//    }
//    func refreshScreen(){
//        view.subviews.forEach { $0.removeFromSuperview() }
//        viewDidLoad()
//    }
//    func didApplyFilter(filterType: DateFilterType) {
//        filteredDates = filterData(by: filterType)
//        updateUIWithFilteredData()
//        filterPopupView.isHidden = true
//    }
//    
//}
//#Preview{
//    CompletedProjectViewController()
//}

import UIKit

class Completed_Project_Detail: UIViewController {
    
    var CompTIndex: Int = 0
    
    private let immediateReviewsKey = "ImmediateReviews"
    private let oneMonthReviewsKey = "OneMonthReviews"
    private let threeMonthReviewsKey = "ThreeMonthReviews"
    
    // MARK: - Existing Data Properties (unchanged)
    var CTArea = UserDefaults.standard.array(forKey: "CompT_Area") as? [Double] ?? []
    var CTExpense = UserDefaults.standard.array(forKey: "CompTExpense") as? [Double] ?? []
    var CTCeilingCategory = UserDefaults.standard.array(forKey: "CompTCeilingCategory") as? [String] ?? []
    var CTHookCategory = UserDefaults.standard.array(forKey: "CompTHookCategory") as? [String] ?? []
    var CTBindingCategory = UserDefaults.standard.array(forKey: "CompTBindingCategory") as? [String] ?? []
    var CTStartDates = UserDefaults.standard.array(forKey: "CompTStartDates") as? [Date] ?? []
    var compDate = UserDefaults.standard.array(forKey: "CompleteDates") as? [Date] ?? []
    var CTCustomerName = UserDefaults.standard.array(forKey: "CompT_CustomerName") as? [String] ?? []
    var CTCustomerAddress = UserDefaults.standard.array(forKey: "CompT_CustomerAddress") as? [String] ?? []
    var CTCustomerPhone = UserDefaults.standard.array(forKey: "CompT_CustomerPhone") as? [String] ?? []
    var CTCustomerArea = UserDefaults.standard.array(forKey: "CompT_CustomerArea") as? [String] ?? []
    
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
    
    // MARK: - Review Data Properties
    var immediateReviews: [String] = []
    var oneMonthReviews: [String] = []
    var threeMonthReviews: [String] = []
    
    // MARK: - UI Components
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
    
    // Review UI Components
    let reviewContainer = UIView()
    let segmentedControl = UISegmentedControl()
    let reviewTableView = UITableView()
    let addReviewButton = UIButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.setNavigationBarHidden(false, animated: false)
        setupUI()
        loadProjectData()
        setupReviewSection()
        loadReviewData()
    }

    private func setupUI() {
        view.backgroundColor = .white
        
        let backButton = UIButton(type: .system)
        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        backButton.tintColor = .black
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        backButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backButton)
        
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            backButton.widthAnchor.constraint(equalToConstant: 30),
            backButton.heightAnchor.constraint(equalToConstant: 30)
        ])
        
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

//            contentView.heightAnchor.constraint(equalTo: scrollView.heightAnchor)
        ])
    }
    
    @objc private func backButtonTapped() {
        let vc = CompletedProjectViewController()
        
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: false, completion: nil)
    }

    private func loadProjectData() {
        let index = 0 // Or use your index logic
        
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
            mainView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 500),

            subView.topAnchor.constraint(equalTo: mainView.topAnchor, constant: 80),
            subView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            subView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            subView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -70)
        ])
        
        // Heading
        let heading = createHeadingLabel(text: "Project Detail")
        contentView.addSubview(heading)
        NSLayoutConstraint.activate([
            heading.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            heading.centerXAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 110)
        ])

        // Customer Name Display
        let customerDisplayLabel = UILabel()
        customerDisplayLabel.text = index < CTCustomerName.count ? CTCustomerName[index] : "Customer Name"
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
            guard CompTIndex < array.count else { return fallback }
            return array[CompTIndex]
        }

        let fields = [
            ("Customer Name", getVal(CTCustomerName, "Name")),
            ("Customer Address", getVal(CTCustomerAddress, "Address")),
            ("Phone Number", getVal(CTCustomerPhone, "03000000000")),
            ("Ceiling-Category", getVal(CTCeilingCategory, "Standard")),
            ("Hook-Category", getVal(CTHookCategory, "C-Hooks")),
            ("Binding-Category", getVal(CTBindingCategory, "Hay")),
            ("Start Date", {
                let formatter = DateFormatter()
                formatter.dateFormat = "dd-MM-yyyy"
                return formatter.string(from: getVal(CTStartDates, Date()))
            }()),
            ("Complete Date", {
                let formatter = DateFormatter()
                formatter.dateFormat = "dd-MM-yyyy"
                return formatter.string(from: getVal(compDate, Date()))
            }()),
            ("Total Area", "\(getVal(CTArea, 0.0)) ft²"),
            ("Total Amount", "\(getVal(CTExpense, 0.0)) Rs.")
        ]

        for (label, value) in fields {
            let field = createTextField(label: label, value: value)
            subView.addSubview(field)
            positionField(field, below: previousField, in: subView, topConstant: spacing)
            previousField = field
        }
//        UITapGestureRecognizer(target: self, action: #selector(deleteTapped(_:)))
        // Delete Button
        let deleteButton = createButton(title: "Delete", color: .red, action: #selector(deleteProject))
        subView.addSubview(deleteButton)

        NSLayoutConstraint.activate([
            deleteButton.centerXAnchor.constraint(equalTo: subView.centerXAnchor),
            deleteButton.widthAnchor.constraint(equalToConstant: 130),
            deleteButton.heightAnchor.constraint(equalToConstant: 55),
            deleteButton.topAnchor.constraint(equalTo: previousField!.bottomAnchor, constant: 30),
            deleteButton.bottomAnchor.constraint(equalTo: subView.bottomAnchor, constant: -20)
        ])
    }
    
    // MARK: - Review Section Setup
//    private func setupReviewSection() {
//        // Review Container
//        reviewContainer.backgroundColor = .white
//        reviewContainer.layer.cornerRadius = 20
//        reviewContainer.layer.shadowColor = UIColor.black.cgColor
//        reviewContainer.layer.shadowOpacity = 0.1
//        reviewContainer.layer.shadowOffset = CGSize(width: 0, height: 2)
//        reviewContainer.layer.shadowRadius = 4
//        reviewContainer.translatesAutoresizingMaskIntoConstraints = false
//        contentView.addSubview(reviewContainer)
//        
//        guard let lastView = contentView.subviews.last else { return }
//        // Position review container below the existing content
//        NSLayoutConstraint.activate([
//            reviewContainer.topAnchor.constraint(equalTo: lastView.bottomAnchor, constant: 30),
//            reviewContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            reviewContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            reviewContainer.heightAnchor.constraint(equalToConstant: 300), // Fixed height
//            reviewContainer.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
//        ])
//        
//        // Review Title
//        let reviewTitle = UILabel()
//        reviewTitle.text = "Project Feedback"
//        reviewTitle.font = UIFont.systemFont(ofSize: 18, weight: .bold)
//        reviewTitle.textColor = .darkGray
//        reviewTitle.translatesAutoresizingMaskIntoConstraints = false
//        reviewContainer.addSubview(reviewTitle)
//        
//        // Segmented Control for review tabs
//        segmentedControl.insertSegment(withTitle: "Initial Feedback", at: 0, animated: false)
//        segmentedControl.insertSegment(withTitle: "30-Day Follow-up", at: 1, animated: false)
//        segmentedControl.insertSegment(withTitle: "90-Day Follow-up", at: 2, animated: false)
//        segmentedControl.selectedSegmentIndex = 0
//        segmentedControl.addTarget(self, action: #selector(reviewTabChanged), for: .valueChanged)
//        segmentedControl.translatesAutoresizingMaskIntoConstraints = false
//        reviewContainer.addSubview(segmentedControl)
//        
//        // Review Table View
//        reviewTableView.delegate = self
//        reviewTableView.dataSource = self
//        reviewTableView.register(ReviewTableViewCell.self, forCellReuseIdentifier: "ReviewCell")
//        reviewTableView.separatorStyle = .none
//        reviewTableView.backgroundColor = .clear
//        reviewTableView.showsVerticalScrollIndicator = false
//        reviewTableView.translatesAutoresizingMaskIntoConstraints = false
//        reviewContainer.addSubview(reviewTableView)
//        
//        // Add Review Button
//        addReviewButton.setTitle("Add Review", for: .normal)
//        addReviewButton.setTitleColor(.white, for: .normal)
//        addReviewButton.backgroundColor = .systemBlue
//        addReviewButton.layer.cornerRadius = 8
//        addReviewButton.addTarget(self, action: #selector(addReviewTapped), for: .touchUpInside)
//        addReviewButton.translatesAutoresizingMaskIntoConstraints = false
//        reviewContainer.addSubview(addReviewButton)
//        
//        // Constraints
//        NSLayoutConstraint.activate([
//            reviewTitle.topAnchor.constraint(equalTo: reviewContainer.topAnchor, constant: 15),
//            reviewTitle.centerXAnchor.constraint(equalTo: reviewContainer.centerXAnchor),
//            
//            segmentedControl.topAnchor.constraint(equalTo: reviewTitle.bottomAnchor, constant: 15),
//            segmentedControl.leadingAnchor.constraint(equalTo: reviewContainer.leadingAnchor, constant: 10),
//            segmentedControl.trailingAnchor.constraint(equalTo: reviewContainer.trailingAnchor, constant: -10),
//            segmentedControl.heightAnchor.constraint(equalToConstant: 35),
//            
//            reviewTableView.topAnchor.constraint(equalTo: segmentedControl.bottomAnchor, constant: 10),
//            reviewTableView.leadingAnchor.constraint(equalTo: reviewContainer.leadingAnchor, constant: 10),
//            reviewTableView.trailingAnchor.constraint(equalTo: reviewContainer.trailingAnchor, constant: -10),
//            reviewTableView.bottomAnchor.constraint(equalTo: addReviewButton.topAnchor, constant: -22),
//            
//            addReviewButton.bottomAnchor.constraint(equalTo: reviewContainer.bottomAnchor, constant: 60),
//            addReviewButton.centerXAnchor.constraint(equalTo: reviewContainer.centerXAnchor),
//            addReviewButton.widthAnchor.constraint(equalToConstant: 150),
//            addReviewButton.heightAnchor.constraint(equalToConstant: 40)
//        ])
//    }
    private func setupReviewSection() {
        // Review Container
        reviewContainer.backgroundColor = .white
        reviewContainer.layer.cornerRadius = 20
        reviewContainer.layer.shadowColor = UIColor.black.cgColor
        reviewContainer.layer.shadowOpacity = 0.1
        reviewContainer.layer.shadowOffset = CGSize(width: 0, height: 2)
        reviewContainer.layer.shadowRadius = 4
        reviewContainer.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(reviewContainer)
        
        // Get the last view in contentView (should be the delete button)
        guard let lastView = contentView.subviews.last else { return }
        
        // Position review container below the delete button
        NSLayoutConstraint.activate([
            reviewContainer.topAnchor.constraint(equalTo: lastView.bottomAnchor, constant: 30),
            reviewContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            reviewContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            reviewContainer.heightAnchor.constraint(equalToConstant: 300), // Fixed height
            reviewContainer.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20) // Important for scroll view
        ])
        
        // Review Title
        let reviewTitle = UILabel()
        reviewTitle.text = "Project Feedback"
        reviewTitle.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        reviewTitle.textColor = .darkGray
        reviewTitle.translatesAutoresizingMaskIntoConstraints = false
        reviewContainer.addSubview(reviewTitle)
        
        // Segmented Control
        segmentedControl.insertSegment(withTitle: "Initial Feedback", at: 0, animated: false)
        segmentedControl.insertSegment(withTitle: "30-Day Follow-up", at: 1, animated: false)
        segmentedControl.insertSegment(withTitle: "90-Day Follow-up", at: 2, animated: false)
        segmentedControl.selectedSegmentIndex = 0
        segmentedControl.addTarget(self, action: #selector(reviewTabChanged), for: .valueChanged)
        segmentedControl.translatesAutoresizingMaskIntoConstraints = false
        reviewContainer.addSubview(segmentedControl)
        
        // Review Table View
        reviewTableView.delegate = self
        reviewTableView.dataSource = self
        reviewTableView.register(ReviewTableViewCell.self, forCellReuseIdentifier: "ReviewCell")
        reviewTableView.separatorStyle = .none
        reviewTableView.backgroundColor = .clear
        reviewTableView.showsVerticalScrollIndicator = false
        reviewTableView.translatesAutoresizingMaskIntoConstraints = false
        reviewContainer.addSubview(reviewTableView)
        
        // Add Review Button - FIXED
        addReviewButton.setTitle("Add Review", for: .normal)
        addReviewButton.setTitleColor(.white, for: .normal)
        addReviewButton.backgroundColor = .systemBlue
        addReviewButton.layer.cornerRadius = 8
        addReviewButton.addTarget(self, action: #selector(addReviewTapped), for: .touchUpInside)
        addReviewButton.translatesAutoresizingMaskIntoConstraints = false
        reviewContainer.addSubview(addReviewButton)
        
        // Constraints - FIXED
        NSLayoutConstraint.activate([
            reviewTitle.topAnchor.constraint(equalTo: reviewContainer.topAnchor, constant: 15),
            reviewTitle.centerXAnchor.constraint(equalTo: reviewContainer.centerXAnchor),
            
            segmentedControl.topAnchor.constraint(equalTo: reviewTitle.bottomAnchor, constant: 15),
            segmentedControl.leadingAnchor.constraint(equalTo: reviewContainer.leadingAnchor, constant: 10),
            segmentedControl.trailingAnchor.constraint(equalTo: reviewContainer.trailingAnchor, constant: -10),
            segmentedControl.heightAnchor.constraint(equalToConstant: 35),
            
            reviewTableView.topAnchor.constraint(equalTo: segmentedControl.bottomAnchor, constant: 10),
            reviewTableView.leadingAnchor.constraint(equalTo: reviewContainer.leadingAnchor, constant: 10),
            reviewTableView.trailingAnchor.constraint(equalTo: reviewContainer.trailingAnchor, constant: -10),
            reviewTableView.bottomAnchor.constraint(equalTo: addReviewButton.topAnchor, constant: -10),
            
            // FIXED: Proper button positioning
            addReviewButton.bottomAnchor.constraint(equalTo: reviewContainer.bottomAnchor, constant: -15),
            addReviewButton.centerXAnchor.constraint(equalTo: reviewContainer.centerXAnchor),
            addReviewButton.widthAnchor.constraint(equalToConstant: 150),
            addReviewButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    private func loadReviewData() {
        if let projectReviews = UserDefaults.standard.dictionary(forKey: "Project_\(CompTIndex)_Reviews") as? [String: [String]] {
            immediateReviews = projectReviews[immediateReviewsKey] ?? []
            oneMonthReviews = projectReviews[oneMonthReviewsKey] ?? []
            threeMonthReviews = projectReviews[threeMonthReviewsKey] ?? []
        } else {
            immediateReviews = []
            oneMonthReviews = []
            threeMonthReviews = []
        }
        reviewTableView.reloadData()
    }

    private func saveReviews() {
        let reviews: [String: [String]] = [
            immediateReviewsKey: immediateReviews,
            oneMonthReviewsKey: oneMonthReviews,
            threeMonthReviewsKey: threeMonthReviews
        ]
        UserDefaults.standard.set(reviews, forKey: "Project_\(CompTIndex)_Reviews")
    }
    
    @objc private func reviewTabChanged() {
        reviewTableView.reloadData()
    }
    
    @objc private func addReviewTapped() {
        let alert = UIAlertController(title: "Add Review",
                                    message: "Share your feedback about this project",
                                    preferredStyle: .alert)
        
        alert.addTextField { textField in
            textField.placeholder = "Enter your review here"
        }
        
        let submitAction = UIAlertAction(title: "Submit", style: .default) { [weak self] _ in
            guard let self = self,
                  let reviewText = alert.textFields?.first?.text,
                  !reviewText.isEmpty else { return }
            
            switch self.segmentedControl.selectedSegmentIndex {
            case 0:
                self.immediateReviews.append(reviewText)
            case 1:
                self.oneMonthReviews.append(reviewText)
            case 2:
                self.threeMonthReviews.append(reviewText)
            default:
                break
            }
            
            self.saveReviews()
            self.reviewTableView.reloadData()
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        
        alert.addAction(submitAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true)
    }
    
//    @objc private func addReviewTapped() {
//        let alert = UIAlertController(title: "Add Review", message: "Share your feedback about this project", preferredStyle: .alert)
//        
//        alert.addTextField { textField in
//            textField.placeholder = "Enter your review here"
//        }
//        
//        let submitAction = UIAlertAction(title: "Submit", style: .default) { [weak self] _ in
//            guard let self = self,
//                  let reviewText = alert.textFields?.first?.text,
//                  !reviewText.isEmpty else { return }
//            
//            switch self.segmentedControl.selectedSegmentIndex {
//            case 0:
//                self.immediateReviews.append(reviewText)
//            case 1:
//                self.oneMonthReviews.append(reviewText)
//            case 2:
//                self.threeMonthReviews.append(reviewText)
//            default:
//                break
//            }
//            
//            self.saveReviews()
//            self.reviewTableView.reloadData()
//        }
//        
//        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
//        
//        alert.addAction(submitAction)
//        alert.addAction(cancelAction)
//        
//        present(alert, animated: true)
//    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            switch segmentedControl.selectedSegmentIndex {
            case 0:
                immediateReviews.remove(at: indexPath.row)
            case 1:
                oneMonthReviews.remove(at: indexPath.row)
            case 2:
                threeMonthReviews.remove(at: indexPath.row)
            default:
                break
            }
            
            saveReviews()
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }
    
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return true
    }
    
    private func removeReviews(forProjectAt index: Int) {
        UserDefaults.standard.removeObject(forKey: "Project_\(index)_Reviews")
    }

    // MARK: - Helper Methods (same as Pending_Project_Detail)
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
    
    @objc private func deleteProject() {
        let alert = UIAlertController(title: "Delete Project",
                                      message: "Are you sure you want to delete this project?",
                                      preferredStyle: .alert)
        
        let deleteAction = UIAlertAction(title: "Delete", style: .destructive) { [weak self] _ in
            guard let self = self else { return }
            
            // Remove all data for this project
            self.removeProject(at: self.CompTIndex)
            
            self.navigationController?.popViewController(animated: true)
        }
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
        
        alert.addAction(deleteAction)
        alert.addAction(cancelAction)
        
        present(alert, animated: true)
    }

    private func removeProject(at index: Int) {
        func removeElement(from key: String, at index: Int) {
            if var array = UserDefaults.standard.array(forKey: key) {
                if index < array.count {
                    array.remove(at: index)
                    UserDefaults.standard.set(array, forKey: key)
                }
            }
        }
        
        // Remove project data from all arrays
        removeElement(from: "CompT_Area", at: index)
        removeElement(from: "CompTExpense", at: index)
        removeElement(from: "CompTCeilingCategory", at: index)
        removeElement(from: "CompTHookCategory", at: index)
        removeElement(from: "CompTBindingCategory", at: index)
        removeElement(from: "CompTStartDates", at: index)
        removeElement(from: "CompleteDates", at: index)
        removeElement(from: "CompT_CustomerName", at: index)
        removeElement(from: "CompT_CustomerAddress", at: index)
        removeElement(from: "CompT_CustomerPhone", at: index)
        removeElement(from: "CompT_CustomerArea", at: index)
        
        // Also remove reviews
        removeReviews(forProjectAt: index)
        
        
        let nav = CompletedProjectViewController()
        nav.modalPresentationStyle = .fullScreen
        self.present(nav, animated: false, completion: nil)
    }
}

// MARK: - TableView Delegate & DataSource
extension Completed_Project_Detail: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch segmentedControl.selectedSegmentIndex {
        case 0: return immediateReviews.count
        case 1: return oneMonthReviews.count
        case 2: return threeMonthReviews.count
        default: return 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ReviewCell", for: indexPath) as! ReviewTableViewCell
        
        switch segmentedControl.selectedSegmentIndex {
        case 0:
            cell.configure(with: immediateReviews[indexPath.row], type: 0)
        case 1:
            cell.configure(with: oneMonthReviews[indexPath.row], type: 1)
        case 2:
            cell.configure(with: threeMonthReviews[indexPath.row], type: 2)
        default:
            break
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
}

// MARK: - Review Table View Cell
class ReviewTableViewCell: UITableViewCell {
    let containerView = UIView()
    let timeLabel = UILabel()
    let reviewLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        selectionStyle = .none
        backgroundColor = .clear
        
        // Container View
        containerView.backgroundColor = .white
        containerView.layer.cornerRadius = 12
        containerView.layer.borderWidth = 1
        containerView.layer.borderColor = UIColor.lightGray.withAlphaComponent(0.3).cgColor
        containerView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(containerView)
        
        // Time Label
        timeLabel.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        timeLabel.textColor = .gray
        timeLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(timeLabel)
        
        // Review Label
        reviewLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        reviewLabel.textColor = .darkGray
        reviewLabel.numberOfLines = 0
        reviewLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(reviewLabel)
        
        // Constraints
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 5),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -5),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5),
            
            timeLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 8),
            timeLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 12),
            timeLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            
            reviewLabel.topAnchor.constraint(equalTo: timeLabel.bottomAnchor, constant: 4),
            reviewLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 12),
            reviewLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            reviewLabel.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -12)
        ])
    }
    
    func configure(with review: String, type: Int) {
        reviewLabel.text = review
        
        switch type {
        case 0: // Immediate feedback
            timeLabel.text = "Immediate Feedback"
            containerView.backgroundColor = UIColor.systemRed.withAlphaComponent(0.1)
            containerView.layer.borderColor = UIColor.systemRed.withAlphaComponent(0.3).cgColor
        case 1: // 30-day follow-up
            timeLabel.text = "30-Day Follow-up"
            containerView.backgroundColor = UIColor.systemYellow.withAlphaComponent(0.1)
            containerView.layer.borderColor = UIColor.systemYellow.withAlphaComponent(0.3).cgColor
        case 2: // 90-day follow-up
            timeLabel.text = "90-Day Follow-up"
            containerView.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.1)
            containerView.layer.borderColor = UIColor.systemGreen.withAlphaComponent(0.3).cgColor
        default:
            break
        }
    }
}

import UIKit

// MARK: - Main Plans View Controller
class PlansViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    private let plans = [
        ("3 Marla", "Ideal for small homes or rooms", "plan_3marla", "2-3 Rooms", "Rs. 80,000 - Rs. 90,000", "Basic Gypsum"),
        ("5 Marla", "Standard size for average homes", "plan_5marla", "3-4 Rooms", "Rs. 100,000 - Rs. 110,000", "Standard Gypsum"),
        ("8 Marla", "Spacious homes with larger rooms", "plan_8marla", "4-5 Rooms", "Rs. 150,000 - Rs. 160,000", "Premium Gypsum"),
        ("10 Marla", "Luxury homes with premium spaces", "plan_10marla", "5-6 Rooms", "Rs. 180,000 - Rs. 190,000", "Designer Gypsum"),
        ("20 Marla", "Mansions and large properties", "plan_20marla", "6-8 Rooms", "Rs. 200,000 - Rs. 210,000", "Luxury Custom")
    ]
    
    private let tableView: UITableView = {
        let table = UITableView()
        table.register(PlanTableViewCell.self, forCellReuseIdentifier: "PlanCell")
        table.separatorStyle = .none
        return table
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
    }
    
    // MARK: - TableView Methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return plans.count
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let plan = plans[indexPath.row]
        let detailVC: UIViewController
        
        switch plan.0 {
        case "3 Marla":
            detailVC = ThreeMarlaDetailViewController()
        case "5 Marla":
            detailVC = FiveMarlaDetailViewController()
        case "8 Marla":
            detailVC = EightMarlaDetailViewController()
        case "10 Marla":
            detailVC = TenMarlaDetailViewController()
        case "20 Marla":
            detailVC = TwentyMarlaDetailViewController()
        default:
            return
        }
        
        navigationController?.pushViewController(detailVC, animated: true)
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PlanCell", for: indexPath) as! PlanTableViewCell
        let plan = plans[indexPath.row]
        cell.configure(
            title: plan.0,
            description: plan.1,
            imageName: plan.2,
            rooms: plan.3,
            price: plan.4,
            ceilingType: plan.5,
            onPlanOrderTapped: { [weak self] planName, price in
                self?.showOrderPlacementScreen(planName: planName, price: price)
            },
            onDetailTapped: { [weak self] in
                self?.showPlanDetail(plan: plan)
            }
        )
        return cell
    }
    
    private func showOrderPlacementScreen(planName: String, price: String) {
        let orderVC = OrderPlacementViewController()
        orderVC.planName = planName
        orderVC.price = price
        orderVC.modalPresentationStyle = .formSheet  // Or .fullScreen or .pageSheet
        present(orderVC, animated: true)
        
        // OR if you want to push instead of presenting modally:
        // navigationController?.pushViewController(orderVC, animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 140
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        view.backgroundColor = .white
        title = "Ceiling Plans"
        
        // Back Button
        let backButton = UIButton(type: .system)
        backButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        backButton.tintColor = .black
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        backButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backButton)
        
        // Title Label
        let titleLabel = UILabel()
        titleLabel.text = "Ceiling Plans"
        titleLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        titleLabel.textColor = .black
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)
        
        // Table View
        tableView.delegate = self
        tableView.dataSource = self
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        
        // Constraints
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            backButton.widthAnchor.constraint(equalToConstant: 44),
            backButton.heightAnchor.constraint(equalToConstant: 44),
            
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            
            tableView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func setupNavigationBar() {
        title = "Ceiling Plans"
        navigationController?.navigationBar.prefersLargeTitles = true
        
        if presentingViewController != nil {
            navigationItem.leftBarButtonItem = UIBarButtonItem(
                title: "Close",
                style: .plain,
                target: self,
                action: #selector(dismissPlans)
            )
        }
    }
        
    private func showPlanDetail(plan: (String, String, String, String, String, String)) {
        let detailVC: UIViewController
        
        switch plan.0 {
        case "3 Marla":
            detailVC = ThreeMarlaDetailViewController()
        case "5 Marla":
            detailVC = FiveMarlaDetailViewController()
        case "8 Marla":
            detailVC = EightMarlaDetailViewController()
        case "10 Marla":
            detailVC = TenMarlaDetailViewController()
        case "20 Marla":
            detailVC = TwentyMarlaDetailViewController()
        default:
            return
        }
        
        navigationController?.pushViewController(detailVC, animated: true)
    }

    private func handlePlanOrderTapped(plan: (String, String, String, String, String, String)) {
        let alert = UIAlertController(
            title: "Start Order Process",
            message: "You're about to order the \(plan.0) plan for \(plan.4). Continue?",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Continue", style: .default) { _ in
            let orderVC = OrderPlacementViewController()
            orderVC.planName = plan.0
            orderVC.price = plan.4
            orderVC.modalPresentationStyle = .fullScreen
            self.navigationController?.pushViewController(orderVC, animated: true)
        })
        
        present(alert, animated: true)
    }
    
    @objc private func backButtonTapped() {
        let orderVC = HomePage()
        orderVC.modalPresentationStyle = .fullScreen
        self.navigationController?.pushViewController(orderVC, animated: true)
        navigationController?.popViewController(animated: true)
    }
    
    @objc private func dismissPlans() {
        dismiss(animated: true)
    }
}

// MARK: - Plan Table View Cell
class PlanTableViewCell: UITableViewCell {
    
    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 0.98, green: 0.98, blue: 0.98, alpha: 1.00)
        view.layer.cornerRadius = 12
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.systemGray5.cgColor
        return view
    }()
    
    private let planImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.layer.cornerRadius = 8
        iv.clipsToBounds = true
        iv.backgroundColor = .systemGray6
        return iv
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = UIColor(red: 0.13, green: 0.17, blue: 0.24, alpha: 1.00)
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14)
        label.textColor = UIColor(red: 0.51, green: 0.55, blue: 0.60, alpha: 1.00)
        label.numberOfLines = 2
        return label
    }()
    
    private let roomsLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        label.textColor = UIColor(red: 0.00, green: 0.48, blue: 1.00, alpha: 1.00)
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        label.textColor = UIColor(red: 0.20, green: 0.78, blue: 0.35, alpha: 1.00)
        return label
    }()
    
    private let planOrderButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Plan'n Order", for: .normal)
        button.backgroundColor = UIColor(red: 0.20, green: 0.78, blue: 0.35, alpha: 1.00)
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 6
        button.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        button.isUserInteractionEnabled = true
        return button
    }()
    
    private let detailButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Detail", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        button.isUserInteractionEnabled = true
        return button
    }()
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        stack.distribution = .fillProportionally
        return stack
    }()
    
    private let buttonStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 8
        stack.distribution = .fillEqually
        return stack
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        selectionStyle = .none
        backgroundColor =  UIColor(red: 0.95, green: 0.95, blue: 0.96, alpha: 1.00)
        
        // Add shadows to container
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOpacity = 0.1
        containerView.layer.shadowOffset = CGSize(width: 0, height: 2)
        containerView.layer.shadowRadius = 4
        
        containerView.addSubview(planImageView)
        containerView.addSubview(stackView)
        containerView.addSubview(buttonStackView)
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(descriptionLabel)
        stackView.addArrangedSubview(roomsLabel)
        stackView.addArrangedSubview(priceLabel)
        
        buttonStackView.addArrangedSubview(planOrderButton)
        buttonStackView.addArrangedSubview(detailButton)
        
        contentView.addSubview(containerView)
        
        containerView.translatesAutoresizingMaskIntoConstraints = false
        planImageView.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false
        buttonStackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            // Container constraints
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            // Image constraints
            planImageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 12),
            planImageView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            planImageView.widthAnchor.constraint(equalToConstant: 80),
            planImageView.heightAnchor.constraint(equalToConstant: 80),
            
            // Stack view constraints
            stackView.leadingAnchor.constraint(equalTo: planImageView.trailingAnchor, constant: 12),
            stackView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            stackView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            
            // Button stack view constraints
            buttonStackView.topAnchor.constraint(equalTo: stackView.bottomAnchor, constant: 12),
            buttonStackView.leadingAnchor.constraint(equalTo: planImageView.trailingAnchor, constant: 12),
            buttonStackView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            buttonStackView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -12),
            buttonStackView.heightAnchor.constraint(equalToConstant: 36)
        ])
    }
    
    func configure(
        title: String,
        description: String,
        imageName: String,
        rooms: String,
        price: String,
        ceilingType: String,
        onPlanOrderTapped: @escaping (String, String) -> Void,
        onDetailTapped: @escaping () -> Void
    ) {
        titleLabel.text = title
        descriptionLabel.text = description
        roomsLabel.text = "🛏️ \(rooms)"
        priceLabel.text = "💲 \(price)"
        
        if let image = UIImage(named: imageName) {
            planImageView.image = image
        }
        
        // Update button action to pass the plan details
        planOrderButton.addAction(UIAction { _ in
            onPlanOrderTapped(title, price)
        }, for: .touchUpInside)
        
        detailButton.addAction(UIAction { _ in onDetailTapped() }, for: .touchUpInside)
    }
//    ) {
//        titleLabel.text = title
//        descriptionLabel.text = description
//        roomsLabel.text = "🛏️ \(rooms)"
//        priceLabel.text = "💲 \(price)"
//        
//        if let image = UIImage(named: imageName) {
//            planImageView.image = image
//        } else {
//            planImageView.image = UIImage(systemName: "house.fill")?
//                .withTintColor(.systemBlue, renderingMode: .alwaysOriginal)
//        }
//        
//        planOrderButton.addAction(UIAction { _ in onPlanOrderTapped() }, for: .touchUpInside)
//        detailButton.addAction(UIAction { _ in onDetailTapped() }, for: .touchUpInside)
//    }
}

// MARK: - Plan Detail View Controller
class PlanDetailViewController: UIViewController {
    
    var planTitle: String?
    var planDescription: String?
    var imageName: String?
    var rooms: String?
    var price: String?
    var ceilingType: String?
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let planImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.layer.cornerRadius = 12
        iv.clipsToBounds = true
        iv.backgroundColor = .systemGray6
        return iv
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold) // Increased from 18
        label.textColor = UIColor(red: 0.13, green: 0.17, blue: 0.24, alpha: 1.00)
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        label.textColor = UIColor(red: 0.20, green: 0.78, blue: 0.35, alpha: 1.00)
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16) // Increased from 14
        label.textColor = UIColor(red: 0.51, green: 0.55, blue: 0.60, alpha: 1.00)
        label.numberOfLines = 2
        return label
    }()
    
    private let specsLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium) // Increased from 14
        label.textColor = UIColor(red: 0.00, green: 0.48, blue: 1.00, alpha: 1.00)
//        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
//        label.numberOfLines = 0
        return label
    }()
    
    private let selectButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Select This Plan", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        button.isUserInteractionEnabled = true
        return button
    }()
    
    private let orderButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Order Now", for: .normal)
        button.backgroundColor = .systemGreen
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        button.isUserInteractionEnabled = true
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        configureData()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        title = "Plan Details"
        
        // Setup scroll view
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        // Add all subviews
        [planImageView, titleLabel, priceLabel, descriptionLabel,
         specsLabel, selectButton, orderButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
        
        // Button targets
        selectButton.addTarget(self, action: #selector(selectPlanTapped), for: .touchUpInside)
        orderButton.addTarget(self, action: #selector(orderButtonTapped), for: .touchUpInside)
        
        // Constraints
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
            
            planImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            planImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            planImageView.widthAnchor.constraint(equalToConstant: 200),
            planImageView.heightAnchor.constraint(equalToConstant: 150),
            
            titleLabel.topAnchor.constraint(equalTo: planImageView.bottomAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            priceLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            priceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            priceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            descriptionLabel.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: 12),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            specsLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 30),
            specsLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            specsLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            selectButton.topAnchor.constraint(equalTo: specsLabel.bottomAnchor, constant: 30),
            selectButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            selectButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            selectButton.heightAnchor.constraint(equalToConstant: 50),
            
            orderButton.topAnchor.constraint(equalTo: selectButton.bottomAnchor, constant: 20),
            orderButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            orderButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            orderButton.heightAnchor.constraint(equalToConstant: 50),
            orderButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 30)
        ])
    }
    
    private func configureData() {
        titleLabel.text = planTitle
        descriptionLabel.text = planDescription
        priceLabel.text = price
        
        if let imageName = imageName, let image = UIImage(named: imageName) {
            planImageView.image = image
        } else {
            planImageView.image = UIImage(systemName: "house.fill")?
                .withTintColor(.systemGray, renderingMode: .alwaysOriginal)
        }
        
        var specsText = ""
        if let rooms = rooms {
            specsText += "🏠 Rooms: \(rooms)\n"
        }
        if let ceilingType = ceilingType {
            specsText += "🏗️ Ceiling Type: \(ceilingType)\n"
        }
        if let price = price {
            specsText += "💲 Price: \(price)\n"
        }
        
        specsText += """
        \n
        This plan includes:
        - High-quality materials
        - Professional installation
        - 1-year warranty
        - Free consultation
        """
        
        specsLabel.text = specsText
    }
    
    @objc private func selectPlanTapped() {
        let alert = UIAlertController(
            title: "Confirm Order",
            message: "Are you sure you want to order the \(planTitle ?? "selected") plan for \(price ?? "the listed price")?",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Confirm", style: .default) { _ in
            let successAlert = UIAlertController(
                title: "Order Placed!",
                message: "Your order for \(self.planTitle ?? "the plan") has been confirmed.",
                preferredStyle: .alert
            )
            successAlert.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(successAlert, animated: true)
        })
        
        present(alert, animated: true)
    }
    
    @objc private func orderButtonTapped() {
        print("Order button tapped") // Debug log to confirm action is triggered
        
        let alert = UIAlertController(
            title: "Confirm Order",
            message: "Are you sure you want to order the \(planTitle ?? "selected") plan for \(price ?? "the listed price")?",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Confirm", style: .default) { _ in
            let successAlert = UIAlertController(
                title: "Order Placed!",
                message: "Your order for \(self.planTitle ?? "the plan") has been confirmed.",
                preferredStyle: .alert
            )
            successAlert.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(successAlert, animated: true)
        })
        
        present(alert, animated: true)
        view.backgroundColor = .white
    }
}

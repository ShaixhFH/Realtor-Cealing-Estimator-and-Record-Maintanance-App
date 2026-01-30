import UIKit

class ThreeMarlaDetailViewController: UIViewController {
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .label
        label.text = "3 Marla Ceiling Plan"
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.text = "Ideal for small homes or rooms"
        return label
    }()
    
    private let keyDetailsSection = DetailSectionView(title: "Key Details")
    private let roomConfigSection = DetailSectionView(title: "Room Configuration")
    private let ceilingSpecsSection = DetailSectionView(title: "Ceiling Specifications")
    private let featuresSection = DetailSectionView(title: "Additional Features")
    private let pricingSection = DetailSectionView(title: "Pricing & Timeline")
    private let customizationSection = DetailSectionView(title: "Customization Options")
    
    private let orderButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Plan & Order", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupViews()
        populateData()
    }
    
    private func setupViews() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
        
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.alignment = .leading
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(descriptionLabel)
        stackView.addArrangedSubview(keyDetailsSection)
        stackView.addArrangedSubview(roomConfigSection)
        stackView.addArrangedSubview(ceilingSpecsSection)
        stackView.addArrangedSubview(featuresSection)
        stackView.addArrangedSubview(pricingSection)
        stackView.addArrangedSubview(customizationSection)
        stackView.addArrangedSubview(orderButton)
        
        contentView.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),
            
            orderButton.widthAnchor.constraint(equalTo: stackView.widthAnchor),
            orderButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        orderButton.addTarget(self, action: #selector(didTapOrderButton), for: .touchUpInside)
    }
    
    private func populateData() {
        keyDetailsSection.addDetailItems([
            "Property Type": "Small Home / Apartment",
            "Ideal For": "Singles, couples, or small families",
            "Total Area": "3 Marla (≈ 750 sq. ft.)"
        ])
        
        roomConfigSection.addDetailItems([
            "Bedrooms": "2",
            "Living/Dining": "1 combined",
            "Bathrooms": "1",
            "Kitchen": "Modular, compact",
            "Balcony": "Optional"
        ])
        
        ceilingSpecsSection.addDetailItems([
            "Type": "Flat ceiling (standard)",
            "Height": "9 ft.",
            "Material": "Gypsum board",
            "Lighting": "Basic recessed LED spots"
        ])
        
        featuresSection.addDetailItems([
            "Space-efficient layout",
            "Standard electrical wiring",
            "Basic ventilation"
        ])
        
        pricingSection.addDetailItems([
            "Starting Price": "$25,000",
            "Construction Time": "3-4 months"
        ])
        
        customizationSection.addDetailItems([
            "Wall Finishes": "Basic paint options",
            "Flooring": "Ceramic tiles or laminate",
            "Fixtures": "Standard fittings"
        ])
    }
    
    @objc private func didTapOrderButton() {
        let alert = UIAlertController(title: "Order Placed", message: "Your 3 Marla ceiling plan order has been received!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
class FiveMarlaDetailViewController: UIViewController {
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .label
        label.text = "3 Marla Ceiling Plan"
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.text = "Ideal for small homes or rooms"
        return label
    }()
    
    private let keyDetailsSection = DetailSectionView(title: "Key Details")
    private let roomConfigSection = DetailSectionView(title: "Room Configuration")
    private let ceilingSpecsSection = DetailSectionView(title: "Ceiling Specifications")
    private let featuresSection = DetailSectionView(title: "Additional Features")
    private let pricingSection = DetailSectionView(title: "Pricing & Timeline")
    private let customizationSection = DetailSectionView(title: "Customization Options")
    
    private let orderButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Plan & Order", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupViews()
        populateData()
    }
    
    private func setupViews() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
        
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.alignment = .leading
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(descriptionLabel)
        stackView.addArrangedSubview(keyDetailsSection)
        stackView.addArrangedSubview(roomConfigSection)
        stackView.addArrangedSubview(ceilingSpecsSection)
        stackView.addArrangedSubview(featuresSection)
        stackView.addArrangedSubview(pricingSection)
        stackView.addArrangedSubview(customizationSection)
        stackView.addArrangedSubview(orderButton)
        
        contentView.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),
            
            orderButton.widthAnchor.constraint(equalTo: stackView.widthAnchor),
            orderButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        orderButton.addTarget(self, action: #selector(didTapOrderButton), for: .touchUpInside)
    }
    
    private func populateData() {
        keyDetailsSection.addDetailItems([
            "Property Type": "Small Home / Apartment",
            "Ideal For": "Singles, couples, or small families",
            "Total Area": "3 Marla (≈ 750 sq. ft.)"
        ])
        
        roomConfigSection.addDetailItems([
            "Bedrooms": "2",
            "Living/Dining": "1 combined",
            "Bathrooms": "1",
            "Kitchen": "Modular, compact",
            "Balcony": "Optional"
        ])
        
        ceilingSpecsSection.addDetailItems([
            "Type": "Flat ceiling (standard)",
            "Height": "9 ft.",
            "Material": "Gypsum board",
            "Lighting": "Basic recessed LED spots"
        ])
        
        featuresSection.addDetailItems([
            "Space-efficient layout",
            "Standard electrical wiring",
            "Basic ventilation"
        ])
        
        pricingSection.addDetailItems([
            "Starting Price": "$25,000",
            "Construction Time": "3-4 months"
        ])
        
        customizationSection.addDetailItems([
            "Wall Finishes": "Basic paint options",
            "Flooring": "Ceramic tiles or laminate",
            "Fixtures": "Standard fittings"
        ])
    }
    
    @objc private func didTapOrderButton() {
        let alert = UIAlertController(title: "Order Placed", message: "Your 3 Marla ceiling plan order has been received!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
class EightMarlaDetailViewController: UIViewController {
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .label
        label.text = "3 Marla Ceiling Plan"
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.text = "Ideal for small homes or rooms"
        return label
    }()
    
    private let keyDetailsSection = DetailSectionView(title: "Key Details")
    private let roomConfigSection = DetailSectionView(title: "Room Configuration")
    private let ceilingSpecsSection = DetailSectionView(title: "Ceiling Specifications")
    private let featuresSection = DetailSectionView(title: "Additional Features")
    private let pricingSection = DetailSectionView(title: "Pricing & Timeline")
    private let customizationSection = DetailSectionView(title: "Customization Options")
    
    private let orderButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Plan & Order", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupViews()
        populateData()
    }
    
    private func setupViews() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
        
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.alignment = .leading
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(descriptionLabel)
        stackView.addArrangedSubview(keyDetailsSection)
        stackView.addArrangedSubview(roomConfigSection)
        stackView.addArrangedSubview(ceilingSpecsSection)
        stackView.addArrangedSubview(featuresSection)
        stackView.addArrangedSubview(pricingSection)
        stackView.addArrangedSubview(customizationSection)
        stackView.addArrangedSubview(orderButton)
        
        contentView.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),
            
            orderButton.widthAnchor.constraint(equalTo: stackView.widthAnchor),
            orderButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        orderButton.addTarget(self, action: #selector(didTapOrderButton), for: .touchUpInside)
    }
    
    private func populateData() {
        keyDetailsSection.addDetailItems([
            "Property Type": "Small Home / Apartment",
            "Ideal For": "Singles, couples, or small families",
            "Total Area": "3 Marla (≈ 750 sq. ft.)"
        ])
        
        roomConfigSection.addDetailItems([
            "Bedrooms": "2",
            "Living/Dining": "1 combined",
            "Bathrooms": "1",
            "Kitchen": "Modular, compact",
            "Balcony": "Optional"
        ])
        
        ceilingSpecsSection.addDetailItems([
            "Type": "Flat ceiling (standard)",
            "Height": "9 ft.",
            "Material": "Gypsum board",
            "Lighting": "Basic recessed LED spots"
        ])
        
        featuresSection.addDetailItems([
            "Space-efficient layout",
            "Standard electrical wiring",
            "Basic ventilation"
        ])
        
        pricingSection.addDetailItems([
            "Starting Price": "$25,000",
            "Construction Time": "3-4 months"
        ])
        
        customizationSection.addDetailItems([
            "Wall Finishes": "Basic paint options",
            "Flooring": "Ceramic tiles or laminate",
            "Fixtures": "Standard fittings"
        ])
    }
    
    @objc private func didTapOrderButton() {
        let alert = UIAlertController(title: "Order Placed", message: "Your 3 Marla ceiling plan order has been received!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
class TenMarlaDetailViewController: UIViewController {
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .label
        label.text = "3 Marla Ceiling Plan"
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.text = "Ideal for small homes or rooms"
        return label
    }()
    
    private let keyDetailsSection = DetailSectionView(title: "Key Details")
    private let roomConfigSection = DetailSectionView(title: "Room Configuration")
    private let ceilingSpecsSection = DetailSectionView(title: "Ceiling Specifications")
    private let featuresSection = DetailSectionView(title: "Additional Features")
    private let pricingSection = DetailSectionView(title: "Pricing & Timeline")
    private let customizationSection = DetailSectionView(title: "Customization Options")
    
    private let orderButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Plan & Order", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupViews()
        populateData()
    }
    
    private func setupViews() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
        
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.alignment = .leading
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(descriptionLabel)
        stackView.addArrangedSubview(keyDetailsSection)
        stackView.addArrangedSubview(roomConfigSection)
        stackView.addArrangedSubview(ceilingSpecsSection)
        stackView.addArrangedSubview(featuresSection)
        stackView.addArrangedSubview(pricingSection)
        stackView.addArrangedSubview(customizationSection)
        stackView.addArrangedSubview(orderButton)
        
        contentView.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),
            
            orderButton.widthAnchor.constraint(equalTo: stackView.widthAnchor),
            orderButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        orderButton.addTarget(self, action: #selector(didTapOrderButton), for: .touchUpInside)
    }
    
    private func populateData() {
        keyDetailsSection.addDetailItems([
            "Property Type": "Small Home / Apartment",
            "Ideal For": "Singles, couples, or small families",
            "Total Area": "3 Marla (≈ 750 sq. ft.)"
        ])
        
        roomConfigSection.addDetailItems([
            "Bedrooms": "2",
            "Living/Dining": "1 combined",
            "Bathrooms": "1",
            "Kitchen": "Modular, compact",
            "Balcony": "Optional"
        ])
        
        ceilingSpecsSection.addDetailItems([
            "Type": "Flat ceiling (standard)",
            "Height": "9 ft.",
            "Material": "Gypsum board",
            "Lighting": "Basic recessed LED spots"
        ])
        
        featuresSection.addDetailItems([
            "Space-efficient layout",
            "Standard electrical wiring",
            "Basic ventilation"
        ])
        
        pricingSection.addDetailItems([
            "Starting Price": "$25,000",
            "Construction Time": "3-4 months"
        ])
        
        customizationSection.addDetailItems([
            "Wall Finishes": "Basic paint options",
            "Flooring": "Ceramic tiles or laminate",
            "Fixtures": "Standard fittings"
        ])
    }
    
    @objc private func didTapOrderButton() {
        let alert = UIAlertController(title: "Order Placed", message: "Your 3 Marla ceiling plan order has been received!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
class TwentyMarlaDetailViewController: UIViewController {
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .label
        label.text = "3 Marla Ceiling Plan"
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.text = "Ideal for small homes or rooms"
        return label
    }()
    
    private let keyDetailsSection = DetailSectionView(title: "Key Details")
    private let roomConfigSection = DetailSectionView(title: "Room Configuration")
    private let ceilingSpecsSection = DetailSectionView(title: "Ceiling Specifications")
    private let featuresSection = DetailSectionView(title: "Additional Features")
    private let pricingSection = DetailSectionView(title: "Pricing & Timeline")
    private let customizationSection = DetailSectionView(title: "Customization Options")
    
    private let orderButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Plan & Order", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupViews()
        populateData()
    }
    
    private func setupViews() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
        
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.alignment = .leading
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(descriptionLabel)
        stackView.addArrangedSubview(keyDetailsSection)
        stackView.addArrangedSubview(roomConfigSection)
        stackView.addArrangedSubview(ceilingSpecsSection)
        stackView.addArrangedSubview(featuresSection)
        stackView.addArrangedSubview(pricingSection)
        stackView.addArrangedSubview(customizationSection)
        stackView.addArrangedSubview(orderButton)
        
        contentView.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),
            
            orderButton.widthAnchor.constraint(equalTo: stackView.widthAnchor),
            orderButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        orderButton.addTarget(self, action: #selector(didTapOrderButton), for: .touchUpInside)
    }
    
    private func populateData() {
        keyDetailsSection.addDetailItems([
            "Property Type": "Small Home / Apartment",
            "Ideal For": "Singles, couples, or small families",
            "Total Area": "3 Marla (≈ 750 sq. ft.)"
        ])
        
        roomConfigSection.addDetailItems([
            "Bedrooms": "2",
            "Living/Dining": "1 combined",
            "Bathrooms": "1",
            "Kitchen": "Modular, compact",
            "Balcony": "Optional"
        ])
        
        ceilingSpecsSection.addDetailItems([
            "Type": "Flat ceiling (standard)",
            "Height": "9 ft.",
            "Material": "Gypsum board",
            "Lighting": "Basic recessed LED spots"
        ])
        
        featuresSection.addDetailItems([
            "Space-efficient layout",
            "Standard electrical wiring",
            "Basic ventilation"
        ])
        
        pricingSection.addDetailItems([
            "Starting Price": "$25,000",
            "Construction Time": "3-4 months"
        ])
        
        customizationSection.addDetailItems([
            "Wall Finishes": "Basic paint options",
            "Flooring": "Ceramic tiles or laminate",
            "Fixtures": "Standard fittings"
        ])
    }
    
    @objc private func didTapOrderButton() {
        let alert = UIAlertController(title: "Order Placed", message: "Your 3 Marla ceiling plan order has been received!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
class DetailSectionView: UIView {
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18, weight: .semibold)
        label.textColor = .label
        return label
    }()
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        return stack
    }()
    
    init(title: String) {
        super.init(frame: .zero)
        titleLabel.text = title
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        addSubview(titleLabel)
        addSubview(stackView)
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            
            stackView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 10),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    func addDetailItems(_ items: [String: String]) {
        for (key, value) in items {
            let itemView = DetailItemView(key: key, value: value)
            stackView.addArrangedSubview(itemView)
        }
    }
    
    func addDetailItems(_ items: [String]) {
        for item in items {
            let label = UILabel()
            label.font = .systemFont(ofSize: 14, weight: .regular)
            label.textColor = .secondaryLabel
            label.text = "• \(item)"
            label.numberOfLines = 0
            stackView.addArrangedSubview(label)
        }
    }
}

class DetailItemView: UIView {
    private let keyLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .label
        label.setContentHuggingPriority(.defaultHigh, for: .horizontal)
        return label
    }()
    
    private let valueLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        return label
    }()
    
    init(key: String, value: String) {
        super.init(frame: .zero)
        keyLabel.text = key
        valueLabel.text = value
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        let horizontalStack = UIStackView(arrangedSubviews: [keyLabel, valueLabel])
        horizontalStack.axis = .horizontal
        horizontalStack.spacing = 8
        horizontalStack.alignment = .top
        
        addSubview(horizontalStack)
        horizontalStack.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            horizontalStack.topAnchor.constraint(equalTo: topAnchor),
            horizontalStack.leadingAnchor.constraint(equalTo: leadingAnchor),
            horizontalStack.trailingAnchor.constraint(equalTo: trailingAnchor),
            horizontalStack.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
}

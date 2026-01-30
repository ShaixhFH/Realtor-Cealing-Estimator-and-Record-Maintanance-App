import UIKit

class ProjectCompletionReceipt: UIViewController {
        
    var ceiling: String = ""
    var name: String = ""
    var address: String = ""
    var PNumber: String = ""
    var area: Double = 0
    var Total_Price: Double = 0
    var StDate: Date = Date()
    var compDate: Date = Date()
    
//    var projectIndex: Int = tempIndex ?? 0
    
    private let downloadButton = UIButton()
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let receiptCard = UIView()
    private let successIcon = UIImageView()
    private let titleLabel = UILabel()
    private let receiptDetailsStack = UIStackView()
    private let doneButton = UIButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        populateData()
        
        print(ceiling)
        print(name)
        print(address)
        print(area)
        print(Total_Price)
        print(StDate)
        print(compDate)
    }
    
    private func setupUI() {
        view.backgroundColor = .systemGroupedBackground
        
        // Scroll View Setup
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        // Receipt Card
        receiptCard.backgroundColor = .white
        receiptCard.layer.cornerRadius = 12
        receiptCard.layer.shadowColor = UIColor.black.cgColor
        receiptCard.layer.shadowOpacity = 0.1
        receiptCard.layer.shadowOffset = CGSize(width: 0, height: 2)
        receiptCard.layer.shadowRadius = 4
        receiptCard.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(receiptCard)
        
        // Success Icon
        successIcon.image = UIImage(systemName: "checkmark.circle.fill")
        successIcon.tintColor = .systemGreen
        successIcon.translatesAutoresizingMaskIntoConstraints = false
        receiptCard.addSubview(successIcon)
        
        // Title Label
        titleLabel.text = "Project Completed Successfully"
        titleLabel.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        receiptCard.addSubview(titleLabel)
        
        // Receipt Details Stack
        receiptDetailsStack.axis = .vertical
        receiptDetailsStack.spacing = 10
        receiptDetailsStack.distribution = .fill // Changed from default
        receiptDetailsStack.alignment = .fill
        receiptDetailsStack.translatesAutoresizingMaskIntoConstraints = false
        receiptCard.addSubview(receiptDetailsStack)
        
        let buttonsStack = UIStackView()
        buttonsStack.axis = .horizontal
        buttonsStack.distribution = .fillEqually
        buttonsStack.spacing = 15
        buttonsStack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(buttonsStack)
        
        // Download Button
        downloadButton.setTitle(" Receipt", for: .normal)
        downloadButton.setImage(UIImage(systemName: "arrow.down.doc"), for: .normal)
        downloadButton.tintColor = .white
        downloadButton.backgroundColor = .systemBlue
        downloadButton.layer.cornerRadius = 8
        downloadButton.addTarget(self, action: #selector(downloadTapped), for: .touchUpInside)
        buttonsStack.addArrangedSubview(downloadButton)
        
        // Done Button
//        doneButton.translatesAutoresizingMaskIntoConstraints = false
        doneButton.setTitle("Done", for: .normal)
        doneButton.backgroundColor = .systemGray
        doneButton.setTitleColor(.white, for: .normal)
        doneButton.layer.cornerRadius = 8
        doneButton.addTarget(self, action: #selector(doneTapped), for: .touchUpInside)
        buttonsStack.addArrangedSubview(doneButton)
        
        // Constraints
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.centerYAnchor.constraint(equalTo: scrollView.centerYAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            receiptCard.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            receiptCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            receiptCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            successIcon.topAnchor.constraint(equalTo: receiptCard.topAnchor, constant: 30),
            successIcon.centerXAnchor.constraint(equalTo: receiptCard.centerXAnchor),
            successIcon.widthAnchor.constraint(equalToConstant: 60),
            successIcon.heightAnchor.constraint(equalToConstant: 60),
            
            titleLabel.topAnchor.constraint(equalTo: successIcon.bottomAnchor, constant: 15),
            titleLabel.leadingAnchor.constraint(equalTo: receiptCard.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: receiptCard.trailingAnchor, constant: -20),
            
            receiptDetailsStack.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 30),
            receiptDetailsStack.leadingAnchor.constraint(equalTo: receiptCard.leadingAnchor, constant: 20),
            receiptDetailsStack.trailingAnchor.constraint(equalTo: receiptCard.trailingAnchor, constant: -20),
            receiptDetailsStack.bottomAnchor.constraint(equalTo: receiptCard.bottomAnchor, constant: -30),
        
            buttonsStack.topAnchor.constraint(equalTo: receiptCard.bottomAnchor, constant: 30),
            buttonsStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            buttonsStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            buttonsStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30),
            buttonsStack.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    @objc private func downloadTapped() {
        // 1. Create PDF data
        let pdfData = createPDF()
        
        // 2. Save to Documents directory
        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let filePath = documentsPath.appendingPathComponent("ProjectReceipt_\(Date().timeIntervalSince1970).pdf")
        
        do {
            try pdfData.write(to: filePath)
            
            // 3. Show share sheet
            let activityVC = UIActivityViewController(activityItems: [filePath], applicationActivities: nil)
            present(activityVC, animated: true)
            
            // For iPad
            if let popover = activityVC.popoverPresentationController {
                popover.sourceView = downloadButton
                popover.sourceRect = downloadButton.bounds
            }
        } catch {
            showAlert(title: "Error", message: "Failed to save receipt: \(error.localizedDescription)")
        }
    }
    
    private func createPDF() -> Data {
        // 1. Create PDF renderer
        let renderer = UIGraphicsPDFRenderer(bounds: receiptCard.bounds)
        
        // 2. Generate PDF data
        let data = renderer.pdfData { context in
            context.beginPage()
            
            // 3. Draw receipt card as PDF
            receiptCard.layer.render(in: context.cgContext)
        }
        
        return data
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    private func populateData() {
        // Clear previous views
        receiptDetailsStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        // Add data to UI using the instance properties
        addDetailRow(title: "Customer Name", value: name.isEmpty ? "N/A" : name)
        addDetailRow(title: "Address", value: address.isEmpty ? "N/A" : address)
        addDetailRow(title: "Phone Number", value: PNumber.isEmpty ? "N/A" : PNumber)
        addDetailRow(title: "Ceiling Type", value: ceiling.isEmpty ? "N/A" : ceiling)
        addDetailRow(title: "Total Area", value: "\(area) ft²")
        
        addDivider()
        addDetailRow(title: "Total Payment", value: "Rs. \(Total_Price)", isBold: true)
        addDetailRow(title: "Payment Status", value: "Paid", valueColor: .systemGreen)
        addDivider()
        
        addDetailRow(title: "Start Date", value: formatDate(StDate))
        addDetailRow(title: "Completion Date", value: formatDate(compDate))
    }
//    
//    private func addDetailRow(title: String, value: String, isBold: Bool = false, valueColor: UIColor = .darkGray) {
//        let row = UIStackView()
//        row.axis = .horizontal
//        row.distribution = .fillProportionally
//        row.spacing = 20
//        row.alignment = .center
//        
//        let titleLabel = UILabel()
//        titleLabel.text = title + ":"
//        titleLabel.font = isBold ? UIFont.systemFont(ofSize: 16, weight: .bold) : UIFont.systemFont(ofSize: 16)
//        titleLabel.textColor = .darkGray
//        titleLabel.setContentHuggingPriority(.defaultHigh, for: .horizontal)
//        
//        let valueLabel = UILabel()
//        valueLabel.text = value
//        valueLabel.font = isBold ? UIFont.systemFont(ofSize: 16, weight: .bold) : UIFont.systemFont(ofSize: 16)
//        valueLabel.textColor = valueColor
//        valueLabel.textAlignment = .right
//        valueLabel.numberOfLines = 0
//        
//        row.addArrangedSubview(titleLabel)
//        row.addArrangedSubview(valueLabel)
//        
//        receiptDetailsStack.addArrangedSubview(row)
//    }
//
    private func addDetailRow(title: String, value: String, isBold: Bool = false, valueColor: UIColor = .darkGray) {
        let row = UIStackView()
        row.axis = .horizontal
        row.distribution = .fill
        row.alignment = .center
        row.spacing = 10
        
        // Configure title label
        let titleLabel = UILabel()
        titleLabel.text = title + ":"
        titleLabel.font = isBold ? UIFont.systemFont(ofSize: 16, weight: .bold) : UIFont.systemFont(ofSize: 16)
        titleLabel.textColor = .darkGray
        titleLabel.setContentHuggingPriority(.required, for: .horizontal)
        titleLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        
        // Configure value label
        let valueLabel = UILabel()
        valueLabel.text = value
        valueLabel.font = isBold ? UIFont.systemFont(ofSize: 16, weight: .bold) : UIFont.systemFont(ofSize: 16)
        valueLabel.textColor = valueColor
        valueLabel.textAlignment = .right
        valueLabel.numberOfLines = 0
        valueLabel.lineBreakMode = .byWordWrapping
        valueLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        
        // Add constraints to prevent compression
        NSLayoutConstraint.activate([
            titleLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: 120), // Minimum width for title
            valueLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: 150) // Minimum width for value
        ])
        
        row.addArrangedSubview(titleLabel)
        row.addArrangedSubview(valueLabel)
        receiptDetailsStack.addArrangedSubview(row)
    }
    private func addDivider() {
        let divider = UIView()
        divider.backgroundColor = .lightGray.withAlphaComponent(0.3)
        divider.translatesAutoresizingMaskIntoConstraints = false
        divider.heightAnchor.constraint(equalToConstant: 1).isActive = true
        receiptDetailsStack.addArrangedSubview(divider)
    }
    
    private func formatDate(_ date: Date?) -> String {
        guard let date = date else { return "N/A" }
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"
        return formatter.string(from: date)
    }
    
    @objc private func doneTapped() {
        let nav = PendingProjectViewController()
        nav.modalPresentationStyle = .fullScreen
        present(nav, animated: false, completion: nil)
    }
}

#Preview{
    ProjectCompletionReceipt()
}

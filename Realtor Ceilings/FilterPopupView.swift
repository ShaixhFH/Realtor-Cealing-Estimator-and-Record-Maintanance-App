import UIKit

protocol FilterPopupViewDelegate: AnyObject {
    func didApplyFilter(filterType: PendingProjectViewController.DateFilterType)
}

class FilterPopupView: UIView {

    weak var delegate: FilterPopupViewDelegate?
    var startDate: Date?
    var endDate: Date?
    var selectedButton: UIButton?
    var selectedSegmentIndex = 0

    let fromButton = UIButton(type: .system)
    let toButton = UIButton(type: .system)
    let datePicker = UIDatePicker()

    let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        customUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        customUI()
    }

    func customUI() {
        backgroundColor = .white
        layer.cornerRadius = 10
        layer.borderWidth = 1
        

        fromButton.setTitle("From", for: .normal)
        toButton.setTitle("To", for: .normal)
        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .inline
        datePicker.isHidden = true

        fromButton.isHidden = true
        toButton.isHidden = true
        
        
        fromButton.addTarget(self, action: #selector(fromButtonTapped), for: .touchUpInside)
        toButton.addTarget(self, action: #selector(toButtonTapped), for: .touchUpInside)

        fromButton.translatesAutoresizingMaskIntoConstraints = false
        toButton.translatesAutoresizingMaskIntoConstraints = false
        datePicker.translatesAutoresizingMaskIntoConstraints = false

        addSubview(fromButton)
        addSubview(toButton)
        addSubview(datePicker)

        NSLayoutConstraint.activate([
            fromButton.topAnchor.constraint(equalTo: topAnchor, constant: 60),
            fromButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),

            toButton.topAnchor.constraint(equalTo: topAnchor, constant: 60),
            toButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),

            datePicker.topAnchor.constraint(equalTo: fromButton.bottomAnchor, constant: -10),
            datePicker.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            datePicker.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),

        ])
        updateButtonVisibility()
    }

    func updateButtonVisibility() {
        let shouldShowButtons = selectedSegmentIndex == 2
        fromButton.isHidden = !shouldShowButtons
        toButton.isHidden = !shouldShowButtons
    }

    @objc func fromButtonTapped() {
        selectedButton = fromButton
        datePicker.isHidden = false
        datePicker.addTarget(self, action: #selector(datePickerValueChanged(_:)), for: .valueChanged)
        datePicker.date = startDate ?? Date()
        datePicker.isUserInteractionEnabled = true
    }

    @objc func toButtonTapped() {
        selectedButton = toButton
        datePicker.isHidden = false
        datePicker.date = endDate ?? Date()
    }

    @objc func datePickerValueChanged(_ sender: UIDatePicker) {
        guard let selectedButton = selectedButton else {
            return
        }

        let selectedDate = sender.date
        let formattedDate = dateFormatter.string(from: selectedDate)

        if selectedButton == fromButton {
            startDate = selectedDate
            fromButton.setTitle(formattedDate, for: .normal)
        } else if selectedButton == toButton {
            endDate = selectedDate
            toButton.setTitle(formattedDate, for: .normal)
        }
    }

    @objc func updateSegmentIndex(_ index: Int) {
        selectedSegmentIndex = index
        updateButtonVisibility()
    }
}
#Preview {
    FilterPopupView()
}

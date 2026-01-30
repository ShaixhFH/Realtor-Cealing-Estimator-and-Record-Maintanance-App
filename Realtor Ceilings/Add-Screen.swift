import UIKit

var selectedCeilingCategory = UserDefaults.standard.array(forKey: "CeilingCategory") as? [String] ?? []
var selectedHookCategory = UserDefaults.standard.array(forKey: "HookCategory") as? [String] ?? []
var selectedBindingCategory = UserDefaults.standard.array(forKey: "BindingCategory") as? [String] ?? []
var selectedUrgentCategory: [String] = UserDefaults.standard.array(forKey: "UrgentCategory") as? [String] ?? []
var height: Int = 0
var width: Int = 0
var Name: [String] = UserDefaults.standard.array(forKey: "Name") as? [String] ?? []
var Address: [String] = UserDefaults.standard.array(forKey: "Address") as? [String] ?? []
var Area: [String] = UserDefaults.standard.array(forKey: "Area") as? [String] ?? []
var PhoneNumer = UserDefaults.standard.array(forKey: "PhoneNumber") as? [String] ?? []
var Total_Area = UserDefaults.standard.array(forKey: "Total_Area") as? [Double] ?? []
var TotalPrice = UserDefaults.standard.array(forKey: "TotalPrice") as? [Double] ?? []
var StartDates = UserDefaults.standard.array(forKey: "StartDates") as? [Date] ?? []
func saveSelection() {

    UserDefaults.standard.set(Name, forKey: "Name")
    UserDefaults.standard.set(Address, forKey: "Address")
    UserDefaults.standard.set(PhoneNumer, forKey: "PhoneNumber")
    UserDefaults.standard.set(Area, forKey: "Area")
    UserDefaults.standard.set(Total_Area, forKey: "Total_Area")
    UserDefaults.standard.set(TotalPrice, forKey: "TotalPrice")
    UserDefaults.standard.set(selectedUrgentCategory, forKey: "UrgentCategory")
    UserDefaults.standard.set(selectedCeilingCategory, forKey: "CeilingCategory")
    UserDefaults.standard.set(selectedBindingCategory, forKey: "BindingCategory")
    UserDefaults.standard.set(selectedHookCategory, forKey: "HookCategory")
    UserDefaults.standard.set(StartDates, forKey: "StartDates")
}
let txtS = UITextField()
let StartDatePicker = UIDatePicker()

class AddNew: UIViewController/*, UITextFieldDelegate*/ {
    

    var currentCeilingCategory: String? = nil
    var currentHookCategory: String? = nil
    var currentBindingCategory: String? = nil
    var currentUrgentCategory: String? = nil
    var currentName: String? = nil
    var currentAddress: String? = nil
    var currentPhoneNumber: String? = nil
    var currentArea: String? = nil
    var currentStDate: Date?
    let calculatedVC = CalculatedResult()
    var isUrgentWorkEnabled: Bool = false
    var urgentWorkDropdown: UIButton!
    
    private let imageView = UIImageView()
    let scrollView = UIScrollView()

    lazy var checkBoxButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(UIImage(systemName: "square"), for: .normal)
        button.setImage(UIImage(systemName: "checkmark.square.fill"), for: .selected)
        button.tintColor = .AddButton
        button.addTarget(self, action: #selector(toggleCheckbox), for: .touchUpInside)
        return button
    }()
    
    class MainContainerView: UIView {
        func ViewContainer() -> UIView  {
            let view  = UIView()
            view.backgroundColor = .mainTop
            view.layer.masksToBounds = true
            return view
        }
        
        class AddProjectContainerView: UIView, UITextFieldDelegate {
            weak var parentVC: AddNew?
            
                let CeilingiconImages: [UIImage?] = [
                    UIImage(named: "Standard"),
                    UIImage(named: "Vaulted"),
                    UIImage(named: "Tray"),
                    UIImage(named: "Aluminum"),
                    UIImage(named: "Cathedral"),
                    UIImage(named: "Beam")

                ]
                let HookiconImages: [UIImage?] = [
                    UIImage(named: "C-Hook"),
                    UIImage(named: "S-Hook"),
                    UIImage(named: "Drop-Cieling-Hook"),
                    UIImage(named: "Hooks"),
                    UIImage(named: "Screw-in-Hook")
                ]
                let BindingImage: [UIImage?] = [
                    UIImage(named: "Hay"),
                    UIImage(named: "Wired")
                ]
            func SubViewContainer() -> UIView  {
                let view  = UIView()
                view.backgroundColor = .white
                view.layer.cornerRadius = 30
                view.layer.masksToBounds = true
                return view
            }
            
            func createDropdownButton(title: String, options: [String], selectionHandler: @escaping (String) -> Void) -> UIButton {
                let button = UIButton(type: .system)
                button.setTitle(title, for: .normal)
                if #available(iOS 15.0, *) {
                    var config = UIButton.Configuration.bordered()
                    config.background.cornerRadius = 13
                    config.titlePadding = 10
                    config.imagePadding = 10
                    config.baseBackgroundColor = .TextField
                    config.baseForegroundColor = .white
                    button.configuration = config
                } else {
                    button.titleEdgeInsets = UIEdgeInsets(top: 0, left: 150, bottom: 0, right: 10)
                }
                button.layer.cornerRadius = 10
                button.setImage(UIImage(systemName: "chevron.down"), for: .normal)
                button.configuration?.imagePlacement = .leading
                button.configuration?.baseForegroundColor = .black
                button.configuration?.imagePadding = 20
                button.frame.size.height = 30
                button.setTitleColor(UIColor.black, for: .normal)
                button.titleLabel?.font = UIFont.systemFont(ofSize: 16,weight: .ultraLight)
                button.contentHorizontalAlignment = .left
                
                var menuItems: [UIAction] = []
                for (index, option) in options.enumerated() {
                    let iconImage = CeilingiconImages.count > index ? CeilingiconImages[index] : nil
                    let action = UIAction(title: option, image: iconImage, handler: { _ in
                        button.setTitle(option, for: .normal)
                        selectionHandler(option)
                    })
                    menuItems.append(action)
                }
                button.menu = UIMenu(title: "Select", children: menuItems)
                button.showsMenuAsPrimaryAction = true
                return button
            }
            
            func HookDropdownButton(title: String, options: [String], selectionHandler: @escaping (String) -> Void) -> UIButton {
                let button = UIButton(type: .system)
                button.setTitle(title, for: .normal)
                if #available(iOS 15.0, *) {
                    var config = UIButton.Configuration.bordered()
                    config.background.cornerRadius = 13
                    config.titlePadding = 10
                    config.imagePadding = 10
                    config.baseBackgroundColor = .TextField
                    config.baseForegroundColor = .white
                    button.configuration = config
                } else {
                    button.titleEdgeInsets = UIEdgeInsets(top: 0, left: 150, bottom: 0, right: 10)
                }
                button.layer.cornerRadius = 10
                button.setImage(UIImage(systemName: "chevron.down"), for: .normal)
                button.configuration?.imagePlacement = .leading
                button.configuration?.baseForegroundColor = .black
                button.configuration?.imagePadding = 20
                button.frame.size.height = 30
                button.setTitleColor(UIColor.black, for: .normal)
                button.titleLabel?.font = UIFont.systemFont(ofSize: 16,weight: .ultraLight)
                button.contentHorizontalAlignment = .left
                
                var menuItems: [UIAction] = []
                for (index, option) in options.enumerated() {
                    let iconImage = HookiconImages.count > index ? HookiconImages[index] : nil
                    let action = UIAction(title: option, image: iconImage, handler: { _ in
                        button.setTitle(option, for: .normal)
                        selectionHandler(option)
                    })
                    menuItems.append(action)
                }
                button.menu = UIMenu(title: "Select", children: menuItems)
                button.showsMenuAsPrimaryAction = true
                return button
            }
            func BindingDropdownButton(title: String, options: [String], selectionHandler: @escaping (String) -> Void) -> UIButton {
                let button = UIButton(type: .system)
                button.setTitle(title, for: .normal)
                if #available(iOS 15.0, *) {
                    var config = UIButton.Configuration.bordered()
                    config.background.cornerRadius = 13
                    config.titlePadding = 10
                    config.imagePadding = 10
                    config.baseBackgroundColor = .TextField
                    config.baseForegroundColor = .white
                    button.configuration = config
                } else {
                    button.titleEdgeInsets = UIEdgeInsets(top: 0, left: 150, bottom: 0, right: 10)
                }
                button.backgroundColor = .TextField
                button.layer.cornerRadius = 10
                button.setImage(UIImage(systemName: "chevron.down"), for: .normal)
                button.configuration?.imagePlacement = .leading
                button.configuration?.baseForegroundColor = .black
                button.configuration?.imagePadding = 20
                button.frame.size.height = 30
                button.setTitleColor(UIColor.black, for: .normal)
                button.titleLabel?.font = UIFont.systemFont(ofSize: 16,weight: .ultraLight)
                button.contentHorizontalAlignment = .left

                var menuItems: [UIAction] = []
                for (index, option) in options.enumerated() {
                    let iconImage = BindingImage.count > index ? BindingImage[index] : nil
                    let action = UIAction(title: option, image: iconImage, handler: { _ in
                        button.setTitle(option, for: .normal)
                        selectionHandler(option)
                    })
                    menuItems.append(action)
                }
                button.menu = UIMenu(title: "Select", children: menuItems)
                button.showsMenuAsPrimaryAction = true
                return button
            }
        
            func UrgentWorkDropdownButton(title: String, options: [String], selectionHandler: @escaping (String) -> Void) -> UIButton {
                let button = UIButton(type: .system)
                button.setTitle(title, for: .normal)
                if #available(iOS 15.0, *) {
                    var config = UIButton.Configuration.bordered()
                    config.background.cornerRadius = 13
                    config.titlePadding = 10
                    config.imagePadding = 10
                    config.baseBackgroundColor = .TextField
                    config.baseForegroundColor = .white
                    button.configuration = config
                } else {
                    button.titleEdgeInsets = UIEdgeInsets(top: 0, left: 150, bottom: 0, right: 10)
                }
                button.layer.cornerRadius = 10
                button.setImage(UIImage(systemName: "chevron.down"), for: .normal)
                button.configuration?.imagePlacement = .leading
                button.configuration?.baseForegroundColor = .black
                button.configuration?.imagePadding = 20
                button.frame.size.height = 30
                button.setTitleColor(UIColor.black, for: .normal)
                button.titleLabel?.font = UIFont.systemFont(ofSize: 16,weight: .ultraLight)
                button.contentHorizontalAlignment = .left
                
                var menuItems: [UIAction] = []
                for (_, option) in options.enumerated() {
//                    let iconImage = HookiconImages.count > index ? HookiconImages[index] : nil
                    let action = UIAction(title: option, handler: { _ in
                        button.setTitle(option, for: .normal)
                        selectionHandler(option)
                    })
                    menuItems.append(action)
                }
                button.menu = UIMenu(title: "Select", children: menuItems)
                button.showsMenuAsPrimaryAction = true
                return button
            }
            
             func Start_Date() -> UITextField {
                 txtS.placeholder = "Select a Date"
                 txtS.textColor = .black
                 txtS.backgroundColor = .TextField
                 txtS.layer.cornerRadius = 15
                 txtS.font = UIFont.systemFont(ofSize: 16)
                 txtS.textAlignment = .left
                 txtS.isUserInteractionEnabled = true

                 let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 220, height: 50))
                 let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
                 label.text = "Start Date"
                 label.textColor = .darkGray
                 label.font = UIFont.systemFont(ofSize: 16, weight: .bold)
                 containerView.addSubview(label)
                 txtS.leftView = containerView
                 txtS.leftViewMode = .always

                 return txtS
             }
            
            func WidthTextField() -> UITextField {
                let txt = UITextField()
                txt.placeholder = "Enter Width in ft "
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.frame.size.height = 50
                txt.keyboardType = .decimalPad
                txt.delegate = self
                let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: txt.frame.height))
                txt.leftView = paddingView
                txt.leftViewMode = .always
                txt.addTarget(self, action: #selector((widthTextFieldDidEndEditing)), for: .editingChanged)
                return txt
            }
            
            @objc private func widthTextFieldDidEndEditing(_ textField: UITextField) {
                if let text = textField.text, let value = Int(text) {
                    width = value
                } else {
                    width = 0
                }
            }
            
            func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
                if textField.placeholder?.contains("width") == true {
                    let allowedCharacters = CharacterSet.decimalDigits
                    let characterSet = CharacterSet(charactersIn: string)
                    return allowedCharacters.isSuperset(of: characterSet) || string == "."
                }
                return true
            }
            
            func HeightTextField() -> UITextField {
                let txt = UITextField()
                txt.placeholder = "Enter Height in ft"
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.frame.size.height = 50
                txt.keyboardType = .decimalPad
                txt.delegate = self
                let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: txt.frame.height))
                txt.leftView = paddingView
                txt.leftViewMode = .always
                txt.addTarget(self, action: #selector((HtextFieldDidEndEditing)), for: .editingChanged)
                return txt
            }
            
            @objc private func HtextFieldDidEndEditing(_ textField: UITextField) {
                if let text = textField.text, let value = Int(text) {
                    height = value
                } else {
                    height = 0
                }
            }
            func NameTextField() -> UITextField {
                let txt = UITextField()
                txt.placeholder = "Enter Full Name"
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.frame.size.height = 50
                txt.keyboardType = .default
                txt.autocapitalizationType = .words
                txt.delegate = self
                txt.autocorrectionType = .no
                let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: txt.frame.height))
                txt.leftView = paddingView
                txt.leftViewMode = .always
                txt.addTarget(self, action: #selector(nameTextFieldDidEndEditing(_:)), for: .editingDidEnd)
                return txt
            }

            @objc private func nameTextFieldDidEndEditing(_ textField: UITextField) {
                guard let text = textField.text?.trimmingCharacters(in: .whitespacesAndNewlines), !text.isEmpty else {
                    parentVC?.currentName = nil
                    return
                }
                parentVC?.currentName = text
                print("Name set to:", text)  // Debug print
            }
            
            func AddressTextField() -> UITextField {
                let txt = UITextField()
                txt.placeholder = "Enter Your Complete Address"
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.frame.size.height = 50
                txt.keyboardType = .default
                txt.autocapitalizationType = .words
                txt.delegate = self
                txt.autocorrectionType = .no
                let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: txt.frame.height))
                txt.leftView = paddingView
                txt.leftViewMode = .always
                txt.addTarget(self, action: #selector(addressTextFieldDidEndEditing(_:)), for: .editingDidEnd)
                return txt
            }
            
            @objc func addressTextFieldDidEndEditing(_ textField: UITextField) {
                parentVC?.currentAddress = textField.text?.trimmingCharacters(in: .whitespacesAndNewlines)
                print("Address set to:", parentVC?.currentAddress ?? "nil")
            }
            
            func NumberTextField() -> UITextField {
                let txt = UITextField()
                txt.placeholder = "Enter Your Phone Number"
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.frame.size.height = 50
                txt.keyboardType = .decimalPad
                txt.delegate = self
                let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: txt.frame.height))
                txt.leftView = paddingView
                txt.leftViewMode = .always
                txt.addTarget(self, action: #selector(phoneTextFieldDidEndEditing(_:)), for: .editingDidEnd)
                return txt
            }
            
            @objc private func phoneTextFieldDidEndEditing(_ textField: UITextField) {
                let text = textField.text?.trimmingCharacters(in: .whitespacesAndNewlines)
                parentVC?.currentPhoneNumber = text?.isEmpty ?? true ? nil : text
                print("Phone set to:", parentVC?.currentPhoneNumber ?? "nil")
            }

            func AreaTextField() -> UITextField {
                let txt = UITextField()
                txt.placeholder = "Enter Your Area"
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.frame.size.height = 50
                txt.keyboardType = .default
                txt.delegate = self
                let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: txt.frame.height))
                txt.leftView = paddingView
                txt.leftViewMode = .always
                txt.addTarget(self, action: #selector(areaTextFieldDidEndEditing(_:)), for: .editingDidEnd)
                return txt
            }
            
            @objc private func areaTextFieldDidEndEditing(_ textField: UITextField) {
                let text = textField.text?.trimmingCharacters(in: .whitespacesAndNewlines)
                parentVC?.currentArea = text?.isEmpty ?? true ? nil : text
                print("Area set to:", parentVC?.currentArea ?? "nil")
            }
            
            func Heading(ProjectName: String) -> UIView {
                let containerView = UIView()
                containerView.layer.cornerRadius = 15
                containerView.backgroundColor = .white
                containerView.translatesAutoresizingMaskIntoConstraints = false
                let headtext = UILabel()
                headtext.text = " \(ProjectName)"
                headtext.textColor = .black
                headtext.font = UIFont.systemFont(ofSize: 20, weight: .bold)
                headtext.textAlignment = .center
                headtext.translatesAutoresizingMaskIntoConstraints = false
                containerView.addSubview(headtext)
                
                UIKit.NSLayoutConstraint.activate([
                    headtext.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
                    headtext.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
                    containerView.heightAnchor.constraint(equalToConstant: 50),
                    containerView.widthAnchor.constraint(equalToConstant: 200)
                ])
                return containerView
            }
            func Submit() -> UIButton {
                let button = UIButton(type: .system)
                button.setTitle("Submit", for: .normal)
                button.setTitleColor(.white, for: .normal)
                button.backgroundColor = .AddButton
                button.layer.cornerRadius = 18
                button.titleLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
                button.translatesAutoresizingMaskIntoConstraints = false
                return button
            }
            func Cancel() -> UIButton {
                let button = UIButton(type: .system)
                button.setTitle("Cancel", for: .normal)
                button.setTitleColor(.white, for: .normal)
                button.backgroundColor = .AddButton
                button.layer.cornerRadius = 18
                button.titleLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
                button.translatesAutoresizingMaskIntoConstraints = false
                return button
            }
        }
    }
    
    func ResetValue(){
        selectedHookCategory.removeAll()
        selectedBindingCategory.removeAll()
        selectedCeilingCategory.removeAll()
        Total_Area.removeAll()
        TotalPrice.removeAll()
        StartDates.removeAll()
        PhoneNumer.removeAll()
        Area.removeAll()
        Address.removeAll()
        Name.removeAll()
        saveSelection()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        ResetValue()
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        view.addGestureRecognizer(tapGesture)

        view.backgroundColor = .white

        // Logo setup
        let logoImageView = UIImageView()
        logoImageView.image = UIImage(named: "Logo")
        logoImageView.contentMode = .scaleAspectFit
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(logoImageView)

        // Main container setup
        let MainClass = MainContainerView()
        MainClass.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(MainClass)

        // Scroll view setup
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.alwaysBounceVertical = true
        view.addSubview(scrollView)

        // Content view for scroll view
        let contentView = UIView()
        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)

        let Class = MainContainerView.AddProjectContainerView()
        Class.parentVC = self
        Class.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(Class)

        let View = MainClass.ViewContainer()
        contentView.addSubview(View)
        View.translatesAutoresizingMaskIntoConstraints = false

        let SubView = Class.SubViewContainer()
        contentView.addSubview(SubView)
        SubView.translatesAutoresizingMaskIntoConstraints = false

        // Constraints for scroll view and content view
        NSLayoutConstraint.activate([
            // Logo constraints
            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -20),
            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 100),
            logoImageView.heightAnchor.constraint(equalToConstant: 100),

            // Scroll view constraints
            scrollView.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: -10),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            // Content view constraints
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            // Other views
            View.leftAnchor.constraint(equalTo: contentView.leftAnchor),
            View.rightAnchor.constraint(equalTo: contentView.rightAnchor),
            View.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 50),
            View.heightAnchor.constraint(equalToConstant: 1500),

            SubView.leftAnchor.constraint(equalTo: contentView.leftAnchor, constant: 16.5),
            SubView.rightAnchor.constraint(equalTo: contentView.rightAnchor, constant: -16.5),
            SubView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 80),
            SubView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
//            SubView.heightAnchor.constraint(equalToConstant: 100)
        ])

        // Form elements
        let dropDown = Class.createDropdownButton(title: "Select Ceiling Category", options: ["Standard", "Vaulted", "Tray", "Aluminum", "Cathedral", "Beam"]) { selectedOption in
            self.currentCeilingCategory = selectedOption
        }
        contentView.addSubview(dropDown)
        dropDown.frame = CGRect(x: 36, y: 180, width: 330, height: 60)

        let HookdropDown = Class.HookDropdownButton(title: "Select Hook-Type", options: ["C-Hooks", "S-Hooks", "Drop-Ceiling", "Hooks", "Screw-in-Hooks"]) { selectedOption in
            self.currentHookCategory = selectedOption
        }
        contentView.addSubview(HookdropDown)
        HookdropDown.frame = CGRect(x: 36, y: 257, width: 330, height: 60)

        let BindingdropDown = Class.BindingDropdownButton(title: "Select Binding-Type", options: ["Hay", "Copper-Wire"]) { selectedOption in
            self.currentBindingCategory = selectedOption
        }
        contentView.addSubview(BindingdropDown)
        BindingdropDown.frame = CGRect(x: 36, y: 335, width: 330, height: 60)

        // Urgent work checkbox and label
        let urgentLabel = UILabel()
        urgentLabel.text = "Urgent Work"
        urgentLabel.textColor = .black
        urgentLabel.font = UIFont.systemFont(ofSize: 16)

        checkBoxButton.translatesAutoresizingMaskIntoConstraints = false
        urgentLabel.translatesAutoresizingMaskIntoConstraints = false

        let urgentStack = UIStackView(arrangedSubviews: [checkBoxButton, urgentLabel])
        urgentStack.axis = .horizontal
        urgentStack.spacing = 10
        urgentStack.alignment = .center
        urgentStack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(urgentStack)

        NSLayoutConstraint.activate([
            urgentStack.topAnchor.constraint(equalTo: BindingdropDown.bottomAnchor, constant: 10),
            urgentStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 36),
            checkBoxButton.widthAnchor.constraint(equalToConstant: 25),
            checkBoxButton.heightAnchor.constraint(equalToConstant: 25)
        ])
        urgentWorkDropdown = Class.UrgentWorkDropdownButton(title: "Select Urgent-Category", options: ["3 Days (+20%)", "5 Days (+15%)", "7 Days (+10%)"]) { selectedOption in
            self.currentUrgentCategory = selectedOption
//            selectedUrgentCategory.append(selectedOption)
            selectedUrgentCategory = [selectedOption]
            UserDefaults.standard.set(selectedUrgentCategory, forKey: "UrgentCategory")
        }
//        urgentWorkDropdown = Class.UrgentWorkDropdownButton(title: "Select Urgent-Category", options: ["3 Days (+20%)", "5 Days (+15%)", "7 Days (+10%)"]) { selectedOption in
//            self.currentUrgentCategory = selectedOption
//        }
        urgentWorkDropdown.isEnabled = false
        urgentWorkDropdown.alpha = 0.5
        contentView.addSubview(urgentWorkDropdown)
        urgentWorkDropdown.frame = CGRect(x: 36, y: 440, width: 330, height: 60)

        // Date picker setup
        StartDatePicker.datePickerMode = .date
        StartDatePicker.preferredDatePickerStyle = .inline
        StartDatePicker.addTarget(self, action: #selector(dateChanged(_:)), for: .valueChanged)
        txtS.inputView = StartDatePicker
        txtS.delegate = self

        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"
        formatter.dateStyle = .medium
        txtS.text = formatter.string(from: Date())
        calculatedVC.StDate = Date()

        // Add other form fields
        let NameTextField = Class.NameTextField()
        NameTextField.frame = CGRect(x: 36, y: 100, width: 330, height: 60)
        contentView.addSubview(NameTextField)

        let dateTextField = Class.Start_Date()
        dateTextField.frame = CGRect(x: 36, y: 520, width: 330, height: 60)
        contentView.addSubview(dateTextField)
        
        let addressTextField = Class.AddressTextField()
        addressTextField.frame = CGRect(x: 36, y: 760, width: 330, height: 60)
        contentView.addSubview(addressTextField)

        let widthTextField = Class.WidthTextField()
        widthTextField.delegate = self
        widthTextField.frame = CGRect(x: 36, y: 600, width: 330, height: 60)
        contentView.addSubview(widthTextField)

        let heightTextField = Class.HeightTextField()
        heightTextField.delegate = self
        heightTextField.frame = CGRect(x: 36, y: 680, width: 330, height: 60)
        contentView.addSubview(heightTextField)
        
        let AreaTextField = Class.AreaTextField()
        AreaTextField.frame = CGRect(x: 36, y: 840, width: 330, height: 60)
        contentView.addSubview(AreaTextField)
        
        let PhNumTextField = Class.NumberTextField()
        PhNumTextField.frame = CGRect(x: 36, y: 920, width: 330, height: 60)
        contentView.addSubview(PhNumTextField)

        let pageName = Class.Heading(ProjectName: "Add Ceiling Details")
        contentView.addSubview(pageName)
        NSLayoutConstraint.activate([
            pageName.centerXAnchor.constraint(equalTo: contentView.centerXAnchor, constant: -85),
            pageName.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20)
        ])

        let Submitbutton = Class.Submit()
        contentView.addSubview(Submitbutton)
        NSLayoutConstraint.activate([
            Submitbutton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor, constant: -100),
            Submitbutton.widthAnchor.constraint(equalToConstant: 130),
            Submitbutton.heightAnchor.constraint(equalToConstant: 55),
            Submitbutton.topAnchor.constraint(equalTo: AreaTextField.bottomAnchor, constant: 110),
            Submitbutton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -50),
        ])

        let Cancelbutton = Class.Cancel()
        contentView.addSubview(Cancelbutton)
        NSLayoutConstraint.activate([
            Cancelbutton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor, constant: 100),
            Cancelbutton.widthAnchor.constraint(equalToConstant: 130),
            Cancelbutton.heightAnchor.constraint(equalToConstant: 55),
            Cancelbutton.topAnchor.constraint(equalTo: AreaTextField.bottomAnchor, constant: 110),
            Cancelbutton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -50),
        ])

        Submitbutton.addTarget(self, action: #selector(Calculation), for: .touchUpInside)
        Cancelbutton.addTarget(self, action: #selector(Home), for: .touchUpInside)
    }
    
    @objc func handleTap(){
        self.view.endEditing(true)
    }
    
    @objc func Calculation() {
        view.endEditing(true)
        
        guard let ceiling = currentCeilingCategory,
              let hook = currentHookCategory,
              let binding = currentBindingCategory,
              let name = currentName, !name.isEmpty,
              let address = currentAddress, !address.isEmpty,
              let phoneNumber = currentPhoneNumber, !phoneNumber.isEmpty,
              let area = currentArea, !area.isEmpty,
              width > 0,
              height > 0 else {
                    print("💥 Validation Failed")
                    print("ceiling: \(String(describing: currentCeilingCategory))")
                    print("hook: \(String(describing: currentHookCategory))")
                    print("binding: \(String(describing: currentBindingCategory))")
                    print("name: \(String(describing: currentName))")
                    print("address: \(String(describing: currentAddress))")
                    print("phoneNumber: \(String(describing: currentPhoneNumber))")
                    print("area: \(String(describing: currentArea))")
                    print("width: \(width), height: \(height)")
            showAlert(message: "Please fill in all required fields before submitting.")
            return
        }
        
        if isUrgentWorkEnabled && currentUrgentCategory == nil {
            showAlert(message: "Please select an urgent work category.")
            return
        }
        
        if !isUrgentWorkEnabled {
            selectedUrgentCategory.append("None")
            UserDefaults.standard.set(selectedUrgentCategory, forKey: "UrgentCategory")
        }
        
        calculatedVC.ceiling1 = ceiling
        calculatedVC.binding1 = binding
        calculatedVC.hook1 = hook
        calculatedVC.name1 = name
        calculatedVC.address1 = address
        calculatedVC.area1 = area
        calculatedVC.PNumber1 = phoneNumber
        calculatedVC.StDate = currentStDate ?? Date()
        calculatedVC.width = width
        calculatedVC.height = height
        
        calculatedVC.modalPresentationStyle = .fullScreen
        self.present(calculatedVC, animated: false, completion: nil)
    }
    
    func showAlert(message: String){
        let alert = UIAlertController(title: "Missing Information", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        present(alert, animated: false, completion: nil)
    }
    
    @objc func toggleCheckbox() {
        checkBoxButton.isSelected = !checkBoxButton.isSelected
        isUrgentWorkEnabled = checkBoxButton.isSelected
        urgentWorkDropdown.isEnabled = isUrgentWorkEnabled
        urgentWorkDropdown.alpha = isUrgentWorkEnabled ? 1.0 : 0.5
    }
    
    @objc private func dismissVC() {
        dismiss(animated: true)
    }
    
    @objc private func handleDoubleTap(_ recognizer: UITapGestureRecognizer) {
        if scrollView.zoomScale == 1 {
            scrollView.setZoomScale(3, animated: true)
        } else {
            scrollView.setZoomScale(1, animated: true)
        }
    }
    
    @objc func Home() {
        let alertController = UIAlertController(title: "Discard Project", message: "Are You sure you want to Exit?", preferredStyle: .alert)
        let yesAction = UIAlertAction(title: "Yes", style: .destructive) { _ in
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = windowScene.windows.first {
                let Hnav = HomePage()
                window.rootViewController = Hnav
                UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: {}, completion: nil)
            }
        }
        let noAction = UIAlertAction(title: "No", style: .cancel, handler: nil)
        alertController.addAction(yesAction)
        alertController.addAction(noAction)
        
        present(alertController, animated: true)
    }
//    @objc func Home() {
//        let alertController = UIAlertController(title: "Discard Project", message: "Are You sure you want to Exit?", preferredStyle: .alert)
//        let yesAction = UIAlertAction(title: "Yes", style: .destructive){ _ in
//            let Hnav = HomePage()
//            Hnav.modalPresentationStyle = .fullScreen
//            self.present(Hnav, animated: false, completion: nil)
//        }
//        let noAction = UIAlertAction(title: "No", style: .cancel, handler: nil)
//        alertController.addAction(yesAction)
//        alertController.addAction(noAction)
//        
//        present(alertController, animated: false)
//    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
       let allowedCharacters = CharacterSet.decimalDigits
       let characterSet = CharacterSet(charactersIn: string)
       return allowedCharacters.isSuperset(of: characterSet)
   }
    @objc func dateChanged(_ sender: UIDatePicker) {
//        DatePicker.isHidden = false
        let selectedDate = sender.date
        calculatedVC.StDate = selectedDate
        print(selectedDate)
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"
        formatter.dateStyle = .medium
        txtS.text = formatter.string(from: sender.date)
        view.endEditing(true)
    }
}
extension AddNew: UITextFieldDelegate {
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        if textField == txtS && textField.text?.isEmpty == true {
            txtS.placeholder = "Select Date"
        }
        return true;
    }
}

extension AddNew: UIScrollViewDelegate {
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        return imageView
    }
}

#Preview{
    AddNew()
}




//        guard let ceiling = currentCeilingCategory,
//                  let hook = currentHookCategory,
//                  let binding = currentBindingCategory,
//                  let name = currentName,
//                  let address = currentAddress,
//                  let phoneNumber = currentPhoneNumber,
//                  let area = currentArea,

//        guard let ceiling = currentCeilingCategory,
//              let hook = currentHookCategory,
//              let binding = currentBindingCategory,
//              let name = currentName, !name.trimmingCharacters(in: .whitespaces).isEmpty,
//              let address = currentAddress, !address.trimmingCharacters(in: .whitespaces).isEmpty,
//              let phoneNumber = currentPhoneNumber, !phoneNumber.trimmingCharacters(in: .whitespaces).isEmpty,
//              let area = currentArea, !area.trimmingCharacters(in: .whitespaces).isEmpty,
//              width > 0,
//              height > 0 else {
//            print("💥 Validation Failed")
//            print("ceiling: \(String(describing: currentCeilingCategory))")
//            print("hook: \(String(describing: currentHookCategory))")
//            print("binding: \(String(describing: currentBindingCategory))")
//            print("name: \(String(describing: currentName))")
//            print("address: \(String(describing: currentAddress))")
//            print("phoneNumber: \(String(describing: currentPhoneNumber))")
//            print("area: \(String(describing: currentArea))")
//            print("width: \(width), height: \(height)")
//
//            showAlert(message: "Please fill in all required fields before submitting.")
//            return
//        }

//        guard let ceiling = currentCeilingCategory,
//              let hook = currentHookCategory,
//              let binding = currentBindingCategory,
//              let name = currentName, !name.trimmingCharacters(in: .whitespaces).isEmpty,
//              let address = currentAddress, !address.trimmingCharacters(in: .whitespaces).isEmpty,
//              let phoneNumber = currentPhoneNumber, !phoneNumber.trimmingCharacters(in: .whitespaces).isEmpty,
//              let area = currentArea, !area.trimmingCharacters(in: .whitespaces).isEmpty,
//              width > 0,
//              height > 0 else {
//            showAlert(message: "Please fill in all required fields before submitting.")
//            return
//        }

//        guard let ceiling = currentCeilingCategory,
//              let hook = currentHookCategory,
//              let binding = currentBindingCategory,
//              let name = currentName, //!name.isEmpty,
//              let address = currentAddress, //!address.isEmpty,
//              let phoneNumber = currentPhoneNumber,
//              let area = currentArea, //!area.isEmpty,
//              width > 0,
//              height > 0 else {
//            showAlert(message: "Please fill in all required fields before submitting.")
//            return
//        }
//

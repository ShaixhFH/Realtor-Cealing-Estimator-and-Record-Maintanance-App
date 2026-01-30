import UIKit

class CalculatedResult: UIViewController {
    
    var ceiling1: String = ""
    var hook1: String = ""
    var binding1: String = ""
    var name1: String = ""
    var address1: String = ""
    var area1: String = ""
    var PNumber1: String = ""
    var width: Int = 0
    var height: Int = 0 
    var Total_Price: Double = 0
    var StDate: Date = Date()
    var isUrgent: Bool = false
    var urgentPlan: String = ""
    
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
    
    class MainContainerView: UIView {
        func ViewContainer() -> UIView  {
            let view  = UIView()
            view.backgroundColor = .mainTop
            view.layer.masksToBounds = true
            return view
        }        
        class AddProjectContainerView: UIView {
            func SubViewContainer() -> UIView  {
                let view  = UIView()
                view.backgroundColor = .white
                view.layer.cornerRadius = 30
                view.layer.masksToBounds = true
                return view
            }
            func Price_SQF(Price: Int) -> UITextField {
                let txt = UITextField()
                txt.text = "\(Price) Rs."
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.font = UIFont.systemFont(ofSize: 16)
                txt.textAlignment = .left
                txt.isUserInteractionEnabled = false
                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
                label.text = "Per Square ft. Price"
                label.textColor = .darkGray
                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
                containerView.addSubview(label)
                txt.leftView = containerView
                txt.leftViewMode = .always
                return txt
            }
            func Area(Area: Double) -> UITextField {
                let txt = UITextField()
                txt.text = "\(Area) ft²"
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.font = UIFont.systemFont(ofSize: 16)
                txt.textAlignment = .left
                txt.isUserInteractionEnabled = false // Make it non-editable
                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
                label.text = "Total Area"
                label.textColor = .darkGray
                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
                containerView.addSubview(label)
                txt.leftView = containerView
                txt.leftViewMode = .always
                return txt
            }
            func Quoted_Price(Initial_Price: Double) -> UITextField {
                let txt = UITextField()
                txt.text = "\(Initial_Price) Rs."
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.font = UIFont.systemFont(ofSize: 16)
                txt.textAlignment = .left
                txt.isUserInteractionEnabled = false
                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
                label.text = "Initial Price"
                label.textColor = .darkGray
                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
                containerView.addSubview(label)
                txt.leftView = containerView
                txt.leftViewMode = .always

                return txt
            }
            func Discount(Discount_Price: Double) -> UITextField {
                let txt = UITextField()
                txt.text = "\(Discount_Price) Rs."
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.font = UIFont.systemFont(ofSize: 16)
                txt.textAlignment = .left
                txt.isUserInteractionEnabled = false
                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
                label.text = "10% Discount"
                label.textColor = .darkGray
                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
                containerView.addSubview(label)
                txt.leftView = containerView
                txt.leftViewMode = .always

                return txt
            }
            func Total_Price(Total_Price: Double) -> UITextField {
                let txt = UITextField()
                txt.text = "\(Total_Price) Rs."
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.font = UIFont.systemFont(ofSize: 16)
                txt.textAlignment = .left
                txt.isUserInteractionEnabled = false
                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
                label.text = "Total Price"
                label.textColor = .darkGray
                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
                containerView.addSubview(label)
                txt.leftView = containerView
                txt.leftViewMode = .always

                return txt
            }            
            func StartDate(SDate: Date) -> UITextField {
                let txt = UITextField()
                txt.text = "\(SDate)"
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 10
                txt.font = UIFont.systemFont(ofSize: 16)
                txt.textAlignment = .left
                txt.isUserInteractionEnabled = false
                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 230, height: 50))
                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
                label.text = "Start Date"
                label.textColor = .darkGray
                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
                containerView.addSubview(label)
                txt.leftView = containerView
                txt.leftViewMode = .always
                return txt
            }
            func Advance_Payment(Advance: Double) -> UITextField {
                let txt = UITextField()
                txt.text = "\(Advance) Rs."
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.font = UIFont.systemFont(ofSize: 16)
                txt.textAlignment = .left
                txt.isUserInteractionEnabled = false
                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
                label.text = "Advance 50% is"
                label.textColor = .darkGray
                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
                containerView.addSubview(label)
                txt.leftView = containerView
                txt.leftViewMode = .always

                return txt
            }
            func Balance_Amount(Balance_Amount: Double) -> UITextField {
                let txt = UITextField()
                txt.text = "\(Balance_Amount) Rs."
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.font = UIFont.systemFont(ofSize: 16)
                txt.textAlignment = .left
                txt.isUserInteractionEnabled = false
                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
                label.text = "Balance"
                label.textColor = .darkGray
                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
                containerView.addSubview(label)
                txt.leftView = containerView
                txt.leftViewMode = .always

                return txt
            }            
            func CustomerName(CName: String) -> UITextField {
                let txt = UITextField()
                txt.text = "\(CName)"
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.font = UIFont.systemFont(ofSize: 16)
                txt.textAlignment = .left
                txt.isUserInteractionEnabled = false
                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 180, height: 50))
                label.text = "Customer Name"
                label.textColor = .darkGray
                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
                containerView.addSubview(label)
                txt.leftView = containerView
                txt.leftViewMode = .always

                return txt
            }
            
            func CustomerAddress(CAddress: String) -> UITextField {
                let txt = UITextField()
                txt.text = "\(CAddress)"
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.font = UIFont.systemFont(ofSize: 16)
                txt.textAlignment = .left
                txt.isUserInteractionEnabled = false // Make it non-editable
                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 150, height: 50))
                label.text = "Customer Address"
                label.textColor = .darkGray
                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
                containerView.addSubview(label)          // Add label inside container
                txt.leftView = containerView        // Set container view as leftView
                txt.leftViewMode = .always

                return txt
            }
            
            func CustomePhNum(CPhNum: String) -> UITextField {
                let txt = UITextField()
                txt.text = "\(CPhNum)"
                txt.textColor = .black
                txt.backgroundColor = .TextField
                txt.layer.cornerRadius = 15
                txt.font = UIFont.systemFont(ofSize: 16)
                txt.textAlignment = .left
                txt.isUserInteractionEnabled = false // Make it non-editable
                let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 50))
                let label = UILabel(frame: CGRect(x: 15, y: 0, width: 150, height: 50))
                label.text = "Phone Number"
                label.textColor = .darkGray
                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
                containerView.addSubview(label)          // Add label inside container
                txt.leftView = containerView        // Set container view as leftView
                txt.leftViewMode = .always

                return txt
            }
            
            func Heading(ProjectName: String) -> UIView {
                let containerView = UIView()
                containerView.layer.cornerRadius = 15
                containerView.backgroundColor = .white
                containerView.translatesAutoresizingMaskIntoConstraints = false
                let headtext = UILabel()
                headtext.text = " \(ProjectName)"
                headtext.textColor = .black
                headtext.font = UIFont.systemFont(ofSize: 23, weight: .bold)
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
            
            
            func createDetailLabel(text: String) -> UILabel {
                let label = UILabel()
                label.text = text
                label.font = UIFont.systemFont(ofSize: 15, weight: .bold)
                label.textColor = .darkGray
                label.setContentHuggingPriority(.defaultHigh, for: .horizontal)
                return label
            }
            
            func createDetailValueLabel(text: String) -> UILabel {
                let label = UILabel()
                label.text = text
                label.font = UIFont.systemFont(ofSize: 16)
                label.textColor = .black
                label.numberOfLines = 0
                label.setContentHuggingPriority(.defaultLow, for: .horizontal)
                return label
            }
            
            func createDetailRow(label: UILabel, value: UILabel) -> UIStackView {
                let stack = UIStackView(arrangedSubviews: [label, value])
                stack.axis = .horizontal
                stack.spacing = 10
                stack.alignment = .top
                return stack
            }
            
            func Savebutton() -> UIButton {
                let button = UIButton(type: .system)
                button.setTitle("Save", for: .normal)
                button.setTitleColor(.white, for: .normal)
                button.backgroundColor = .SavedButton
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
//    Main
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        let logoImageView = UIImageView()
        logoImageView.image = UIImage(named: "Logo")
        logoImageView.contentMode = .scaleAspectFit
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(logoImageView)
        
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
        
        
        let MainClass = MainContainerView()
        MainClass.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(MainClass)
        
        let Class = MainContainerView.AddProjectContainerView()
        Class.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(Class)
        
        
        let View = MainClass.ViewContainer()
        contentView.addSubview(View)
        View.translatesAutoresizingMaskIntoConstraints = false
        
        let SubView = Class.SubViewContainer()
        contentView.addSubview(SubView)
        SubView.translatesAutoresizingMaskIntoConstraints = false
                
        NSLayoutConstraint.activate([
            MainClass.topAnchor.constraint(equalTo: contentView.topAnchor),
            MainClass.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            MainClass.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            MainClass.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            View.topAnchor.constraint(equalTo: contentView.topAnchor),
            View.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            View.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            View.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 100),
            
            SubView.topAnchor.constraint(equalTo: View.topAnchor, constant: 80),
            SubView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            SubView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            SubView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30),
            contentView.heightAnchor.constraint(greaterThanOrEqualTo: view.heightAnchor, multiplier: 1)
        ])
        
        let pageName = Class.Heading(ProjectName: "Estimated Price")
        contentView.addSubview(pageName)
        NSLayoutConstraint.activate([
            pageName.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            pageName.centerXAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 120)
        ])
        
        let area = Double(width) * Double(height)
        
        _ = Class.CustomerName(CName: name1.isEmpty ? "Unknown" : name1)
        _ = Class.CustomerAddress(CAddress: address1.isEmpty ? "Unknown" : address1)
        _ = Class.CustomePhNum(CPhNum: PNumber1.isEmpty ? "Unknown" : PNumber1)
        
        var Ceilingprice: Int = 0
        var HookPrice: Double = 0
        var Binding_Price: Double = 0
        
        switch ceiling1 {
        case "Standard": Ceilingprice = 100
        case "Vaulted": Ceilingprice = 150
        case "Tray": Ceilingprice = 190
        case "Aluminum": Ceilingprice = 210
        case "Cathedral": Ceilingprice = 130
        case "Beam": Ceilingprice = 125
        default: Ceilingprice = 0
        }
        
        switch hook1 {
        case "C-Hooks": HookPrice = 5
        case "S-Hooks": HookPrice = 7
        case "Drop-Ceiling": HookPrice = 10
        case "Screw-in-Hooks": HookPrice = 15
        case "Hooks": HookPrice = 8
        default: HookPrice = 0
        }
        
        switch binding1 {
        case "Hay": Binding_Price = 30
        case "Coppered-Wired": Binding_Price = 20
        default: Binding_Price = 0
        }
        
        // Rest of the calculations can remain the same
        HookPrice = HookPrice * area
        Binding_Price = Binding_Price * area
        let Initial_price: Double = (area * Double(Ceilingprice)) + HookPrice + Binding_Price
        let Discount: Double = Initial_price/10
        Total_Price = Initial_price - Discount
        let Advance: Double = Total_Price/2

        // For the text fields, you can now directly use the non-optional values
        var text = Class.CustomerName(CName: name1.isEmpty ? "Unknown" : name1)
        SubView.addSubview(text)
        text.frame = CGRect(x: 15, y: 25, width: 330, height: 50)

        text = Class.CustomerAddress(CAddress: address1.isEmpty ? "Unknown" : address1)
        SubView.addSubview(text)
        text.frame = CGRect(x: 15, y: 90, width: 330, height: 50)

        text = Class.CustomePhNum(CPhNum: PNumber1.isEmpty ? "Unknown" : PNumber1)
        SubView.addSubview(text)
        text.frame = CGRect(x: 15, y: 155, width: 330, height: 50)

        text = Class.Area(Area: area)
        SubView.addSubview(text)
        text.frame = CGRect(x: 15, y: 220, width: 330, height: 50)
        
        text = Class.Price_SQF(Price: Ceilingprice)
        SubView.addSubview(text)
        text.frame = CGRect(x: 15, y: 285, width: 330, height: 50)
        
        text = Class.Quoted_Price(Initial_Price: Initial_price)
        SubView.addSubview(text)
        text.frame = CGRect(x: 15, y: 350, width: 330, height: 50)
        
        text = Class.Discount(Discount_Price: Discount)
        SubView.addSubview(text)
        text.frame = CGRect(x: 15, y: 415, width: 330, height: 50)
        
        text = Class.Total_Price(Total_Price: Total_Price)
        SubView.addSubview(text)
        text.frame = CGRect(x: 15, y: 480, width: 330, height: 50)
        
        text = Class.Advance_Payment(Advance: Advance)
        SubView.addSubview(text)
        text.frame = CGRect(x: 15, y: 545, width: 330, height: 50)
        
        text = Class.Balance_Amount(Balance_Amount: Advance)
        SubView.addSubview(text)
        text.frame = CGRect(x: 15, y: 610, width: 330, height: 50)
        
        let Savebutton = Class.Savebutton()
        SubView.addSubview(Savebutton)
        NSLayoutConstraint.activate([
            Savebutton.leftAnchor.constraint(equalTo: SubView.leftAnchor, constant: 25),
            Savebutton.topAnchor.constraint(equalTo: text.bottomAnchor, constant: 30),
            Savebutton.widthAnchor.constraint(equalToConstant: 130),
            Savebutton.heightAnchor.constraint(equalToConstant: 60),
            Savebutton.bottomAnchor.constraint(equalTo: SubView.bottomAnchor, constant: -35),
        ])
        let Cancelbutton = Class.Cancel()
        SubView.addSubview(Cancelbutton)
        NSLayoutConstraint.activate([
            Cancelbutton.leftAnchor.constraint(equalTo: SubView.leftAnchor, constant: 215),
            Cancelbutton.topAnchor.constraint(equalTo: text.bottomAnchor, constant: 30),
            Cancelbutton.widthAnchor.constraint(equalToConstant: 130),
            Cancelbutton.heightAnchor.constraint(equalToConstant: 60),
            Cancelbutton.bottomAnchor.constraint(equalTo: SubView.bottomAnchor, constant: -35),
        ])
        Savebutton.addTarget(self, action: #selector(Save), for: .touchUpInside)
        Cancelbutton.addTarget(self, action: #selector(Cancel), for: .touchUpInside)
    }
    @objc func Save() {
        
        let calculatedArea = Double(width) * Double(height)
        
        Total_Area.append(calculatedArea)
        selectedCeilingCategory.append(ceiling1)
        selectedHookCategory.append(hook1)
        selectedBindingCategory.append(binding1)
        Name.append(name1)
        Address.append(address1)
        Area.append(area1)
        PhoneNumer.append(PNumber1)
        TotalPrice.append(Total_Price)
        StartDates.append(StDate)
                
        saveSelection()
        
        let alert = UIAlertController(title: "Success", message: "Your Data is Saved!", preferredStyle: .alert)
        present(alert, animated: true)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0){
            alert.dismiss(animated: true)
            let nav = HomePage()
            nav.modalPresentationStyle = .fullScreen
            self.present(nav, animated: false, completion: nil)
        }
    }
    @objc func Cancel() {
        
        let alertController = UIAlertController(title: "Discard Project", message: "Are You sure you want to Exit?", preferredStyle: .alert)
        let yesAction = UIAlertAction(title: "Yes", style: .destructive){ _ in
            print(selectedHookCategory)
            let Hnav = HomePage()
            Hnav.modalPresentationStyle = .fullScreen
            self.present(Hnav, animated: true, completion: nil)
        }
        let noAction = UIAlertAction(title: "No", style: .cancel, handler: nil)
        alertController.addAction(yesAction)
        alertController.addAction(noAction)
        
        present(alertController, animated: true)
    }
}
#Preview{
    CalculatedResult()
}


//        Total_Area.append(Double(width) * Double(height))
//        selectedCeilingCategory.append(ceiling1 ?? " ")
//        selectedHookCategory.append(hook1 ?? " ")
//        selectedBindingCategory.append(binding1 ?? " ")
//        Name.append(name1 ?? " ")
//        Address.append(address1 ?? " ")
//        Area.append(area1 ?? " ")
//        PhoneNumer.append(PNumber1 ?? " ")
//        TotalPrice.append(Total_Price ?? 0)
//        StartDates.append(StDate ?? Date())


//        var area: Double?
//        if width > 0 && height > 0 {
//            area = Double(width) * Double(height)
//        } else {
//            area = 0
//        }
//        }
//        HookPrice = HookPrice *  (area ?? 1)
//        Binding_Price = Binding_Price * (area ?? 1)
//        let Initial_price: Double = ((area ?? 1) * Double(Ceilingprice)) + HookPrice + Binding_Price
//        let Discount: Double = Initial_price/10
//        Total_Price = Initial_price - Discount
////        let Advance: Double = (Total_Price ?? 0)/2
//        var text = Class.CustomerName(CName: name1 ?? "Unkonwn")
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 20, y: 25, width: 330, height: 50)
//        text = Class.CustomerAddress(CAddress: address1 ?? "Unkonwn")
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 20, y: 90, width: 330, height: 50)
//        text = Class.CustomePhNum(CPhNum: PNumber1 ?? "Unkonwn")
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 20, y: 155, width: 330, height: 50)
//        text = Class.Area(Area: area ?? 0)
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 20, y: 220, width: 330, height: 50)
//        text = Class.Price_SQF(Price: Ceilingprice)
//        SubView.addSubview(text)
//        text.frame = CGRect(x: 20, y: 285, width: 330, height: 50)



//            Savebutton.widthAnchor.constraint(equalToConstant: 130),
//            Savebutton.heightAnchor.constraint(equalToConstant: 55),
//            Savebutton.topAnchor.constraint(equalTo: Class.topAnchor, constant: 820),
//            Cancelbutton.centerXAnchor.constraint(equalTo: Class.centerXAnchor, constant: 300),
//            Cancelbutton.widthAnchor.constraint(equalToConstant: 130),
//            Cancelbutton.heightAnchor.constraint(equalToConstant: 55),
//            Cancelbutton.topAnchor.constraint(equalTo: Class.topAnchor, constant: 820),
//            Cancelbutton.bottomAnchor.constraint(equalTo: Class.bottomAnchor, constant: -260),

//        let MainClass = MainContainerView()
//        MainClass.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(MainClass)
//
//        let Class = MainContainerView.AddProjectContainerView()
//        Class.translatesAutoresizingMaskIntoConstraints = false
//        scrollView.addSubview(Class)
//
//        let View = MainClass.ViewContainer()
//        view.addSubview(View)
//        View.translatesAutoresizingMaskIntoConstraints = false
//
//        let SubView = Class.SubViewContainer()
//        view.addSubview(SubView)
//        SubView.translatesAutoresizingMaskIntoConstraints = false
//        NSLayoutConstraint.activate([
//            View.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 20),
//            View.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
//            View.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
//            View.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
//            View.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.837)
////            View.leftAnchor.constraint(equalTo: view.leftAnchor),
////            View.rightAnchor.constraint(equalTo: view.rightAnchor),
////            View.bottomAnchor.constraint(equalTo: view.bottomAnchor),
////            View.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.837)
//        ])
//        /*UIKit.*/
//        NSLayoutConstraint.activate([
//            SubView.topAnchor.constraint(equalTo: View.topAnchor, constant: 80),
//            SubView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            SubView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
////            SubView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -100),
////            SubView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 16.5),
////            SubView.rightAnchor.constraint(equalTo: view.rightAnchor),
////            SubView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: 120),
//////            SubView.bottomAnchor.constraint(equalTo: view.topAnchor, constant: 10),
//            SubView.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 0.87),
//            SubView.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.92)
//        ])
//
//        UIKit.NSLayoutConstraint.activate([
//            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -20),
//            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            logoImageView.widthAnchor.constraint(equalToConstant: 100),
//            logoImageView.heightAnchor.constraint(equalToConstant: 100)
//        ])


//        let customerDetailsContainer = UIView()
//        customerDetailsContainer.backgroundColor = .white
//        customerDetailsContainer.layer.cornerRadius = 15
//        customerDetailsContainer.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(customerDetailsContainer)
//
//        NSLayoutConstraint.activate([
//            customerDetailsContainer.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 20),
//            customerDetailsContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
//            customerDetailsContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
//            customerDetailsContainer.heightAnchor.constraint(equalToConstant: 200)
//        ])

// Customer Name Label
//        let nameLabel = Class.createDetailLabel(text: "Name:")
//        let nameValue = Class.createDetailValueLabel(text: name1 ?? "Not provided")
//
//        // Phone Number Label
//        let phoneLabel = Class.createDetailLabel(text: "Phone:")
//        let phoneValue = Class.createDetailValueLabel(text: PNumber1 != nil ? "\(PNumber1!)" : "Not provided")
//
//        // Address Label
//        let addressLabel = Class.createDetailLabel(text: "Address:")
//        let addressValue = Class.createDetailValueLabel(text: address1 ?? "Not provided")
//        addressValue.numberOfLines = 0 // Allow multiple lines for address
//
//        // Area Label
//        let areaLabel = Class.createDetailLabel(text: "Area:")
//        let areaValue = Class.createDetailValueLabel(text: area1 ?? "Not provided")

// Stack View for customer details
//        let detailsStack = UIStackView(arrangedSubviews: [
//            Class.createDetailRow(label: nameLabel, value: nameValue),
//            Class.createDetailRow(label: phoneLabel, value: phoneValue),
//            Class.createDetailRow(label: addressLabel, value: addressValue),
//            Class.createDetailRow(label: areaLabel, value: areaValue)
//        ])
//        detailsStack.axis = .vertical
//        detailsStack.spacing = 10
//        detailsStack.translatesAutoresizingMaskIntoConstraints = false
//        customerDetailsContainer.addSubview(detailsStack)
//
//        NSLayoutConstraint.activate([
//            detailsStack.topAnchor.constraint(equalTo: customerDetailsContainer.topAnchor, constant: 15),
//            detailsStack.leadingAnchor.constraint(equalTo: customerDetailsContainer.leadingAnchor, constant: 15),
//            detailsStack.trailingAnchor.constraint(equalTo: customerDetailsContainer.trailingAnchor, constant: -15),
//            detailsStack.bottomAnchor.constraint(equalTo: customerDetailsContainer.bottomAnchor, constant: -15)
//        ])

//        if currentIndex + 1 < Total_Area.count {
//            Total_Area[currentIndex + 1] = Double(width) * Double(height)
//        } else {//        }
//        UserDefaults.standard.set(Total_Area, forKey: "Total_Area")
//        if let width = width, let height = height {

//import UIKit
//
//class HomePage: UIViewController {
//        
//    lazy var  ViewContainer: UIView = {
//        let view  = UIView()
//        view.backgroundColor = .systemGray5
//        view.layer.cornerRadius = 50
//        view.layer.masksToBounds = true
//        view.addSubview(myButton)
//        return view
//    }()
//    let myButton: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("Current Orders", for: .normal)
//        button.setTitleColor(.white, for: .normal)
//        button.backgroundColor = .SavedButton
//        button.layer.cornerRadius = 18
//        button.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
//        button.translatesAutoresizingMaskIntoConstraints = false
//        return button
//    }()
//    let  Completed: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("Closed Orders", for: .normal)
//        button.setTitleColor(.white, for: .normal)
//        button.backgroundColor = .CompleteButton
//        button.layer.cornerRadius = 18
//        button.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
//        button.translatesAutoresizingMaskIntoConstraints = false
//        return button
//    }()
//    
//    let AddButton: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("Start New", for: .normal)
//        button.setTitleColor(.white, for: .normal)
//        button.backgroundColor = .AddButton
//        button.layer.cornerRadius = 18
//        button.titleLabel?.font = UIFont.systemFont(ofSize: 22, weight: .bold)
//        button.translatesAutoresizingMaskIntoConstraints = false
//        return button
//    }()
//    let label: UILabel = {
//        let lbl = UILabel()
//        lbl.text = "Welcome to REALTOR CEILINGS"
//        lbl.textColor = .black
//        lbl.font = UIFont.systemFont(ofSize: 18, weight: .bold)
//        lbl.textAlignment = .center
//        lbl.translatesAutoresizingMaskIntoConstraints = false
//        return lbl
//    }()
//    let textView: UILabel = {
//        let text = UILabel()
//        text.text = "Calculate Ceilings Area, and Estimation Price Based on Ceiling, Hook and Binding types."
//        text.font = UIFont.systemFont(ofSize: 16)
//        text.textColor = .black
//        text.textAlignment = .center
//        text.numberOfLines = 3
//        text.lineBreakMode = .byWordWrapping
//        text.translatesAutoresizingMaskIntoConstraints = false
//        return text
//    }()
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
////        view.backgroundColor = .mainTop
//        
//        
//        let logoImageView = UIImageView()
//        logoImageView.image = UIImage(named: "Logo")
//        logoImageView.contentMode = .scaleAspectFit
//        logoImageView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(logoImageView)
//        
//        NSLayoutConstraint.activate([
//            logoImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: -20),
//            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor), //constant: 140),
//            logoImageView.widthAnchor.constraint(equalToConstant: 100),
//            logoImageView.heightAnchor.constraint(equalToConstant: 100)
//        ])
//        
//        view.addSubview(ViewContainer)
//        ViewContainer.translatesAutoresizingMaskIntoConstraints = false
//
//        NSLayoutConstraint.activate([
//            ViewContainer.leftAnchor.constraint(equalTo: view.leftAnchor),
//            ViewContainer.rightAnchor.constraint(equalTo: view.rightAnchor),
//            ViewContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
//            ViewContainer.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.837)
//        ])
//        
//        view.addSubview(label)
//        NSLayoutConstraint.activate([
//            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            label.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -165)
//        ])
//        view.addSubview(textView)
//        NSLayoutConstraint.activate([
//            textView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            textView.topAnchor.constraint(equalTo: view.topAnchor, constant: 250),
//            textView.widthAnchor.constraint(equalToConstant: 300),
//            textView.heightAnchor.constraint(equalToConstant: 150)
//        ])
//        
//        myButton.addTarget(self, action: #selector(SavedButton), for: .touchUpInside)
//        AddButton.addTarget(self, action: #selector(Addbutton), for: .touchUpInside)
//        Completed.addTarget(self, action: #selector(Complete), for: .touchUpInside)
//
//        
//        ViewContainer.addSubview(myButton)
//        NSLayoutConstraint.activate([
//            myButton.centerXAnchor.constraint(equalTo: ViewContainer.centerXAnchor),
//            myButton.centerYAnchor.constraint(equalTo: ViewContainer.centerYAnchor, constant: 0),
//            myButton.widthAnchor.constraint(equalToConstant: 200),
//            myButton.heightAnchor.constraint(equalToConstant: 72),
//        ])
//        ViewContainer.addSubview(AddButton)
//        NSLayoutConstraint.activate([
//            AddButton.centerXAnchor.constraint(equalTo: ViewContainer.centerXAnchor),
//            AddButton.centerYAnchor.constraint(equalTo: ViewContainer.centerYAnchor, constant: -90),
//            AddButton.widthAnchor.constraint(equalToConstant: 200),
//            AddButton.heightAnchor.constraint(equalToConstant: 72),
//        ])
//        ViewContainer.addSubview(Completed)
//        NSLayoutConstraint.activate([
//            Completed.centerXAnchor.constraint(equalTo: ViewContainer.centerXAnchor),
//            Completed.centerYAnchor.constraint(equalTo: ViewContainer.centerYAnchor, constant: 90),
//            Completed.widthAnchor.constraint(equalToConstant: 200),
//            Completed.heightAnchor.constraint(equalToConstant: 72),
//        ])
//    }
//    @objc func SavedButton() {
//        let nav = PendingProjectViewController()
//        nav.modalPresentationStyle = .fullScreen
//        self.present(nav, animated: true, completion: nil)
//        
//    }
//    @objc func Complete() {
//        let nav = CompletedProjectViewController()
//        nav.modalPresentationStyle = .fullScreen
//        self.present(nav, animated: true, completion: nil)
//        
//    }
//    
//    @objc func Addbutton() {
//        let nav = AddNew()
//        nav.modalPresentationStyle = .fullScreen
//        self.present(nav, animated: true, completion: nil)
//    }
//    
//}
//
//extension UIColor{
//    static func rgb(red: CGFloat,green: CGFloat ,blue: CGFloat) -> UIColor{
//        return UIColor(red: red/255, green: green/255 , blue: blue/255, alpha: 0.72)
//    }
//    
//    static let mainTop = UIColor.rgb(red: 190, green: 220, blue: 230)
//    static let SavedButton = UIColor.rgb(red: 128, green: 0, blue: 0)
//    static let CompleteButton = UIColor.rgb(red: 201, green: 139, blue: 14)
//    static let AddButton = UIColor.rgb(red: 80, green: 135, blue: 110)
//    static let SavedProjectContainer = UIColor.rgb(red: 83, green: 75, blue: 61)
//    static let TextField = UIColor.rgb(red: 158, green: 203, blue: 212)
//    static let SavedField = UIColor.rgb(red: 254, green: 254, blue: 254)
//    
//}
//
//extension UIView {
//
//    func anchor(top: NSLayoutYAxisAnchor? = nil,
//        left: NSLayoutXAxisAnchor? = nil,
//        bottom: NSLayoutYAxisAnchor? = nil,
//        right: NSLayoutXAxisAnchor? = nil,
//        paddingTop: CGFloat? = 0,
//        paddingLeft: CGFloat? = 0,
//        paddingBottom: CGFloat? = 0,
//        paddingRight: CGFloat? = 0,
//        width: CGFloat? = nil,
//        height: CGFloat? = nil,
//        cornerRadius: CGFloat? = nil
//    ) {
//        translatesAutoresizingMaskIntoConstraints = false
//        if let top = top {
//            topAnchor.constraint(equalTo: top, constant: paddingTop!).isActive = true
//        }
//        if let left = left {
//            leftAnchor.constraint(equalTo: left, constant: paddingLeft!).isActive = true
//        }
//        if let bottom = bottom {
//            if let paddingBottom = paddingBottom {
//                bottomAnchor.constraint(equalTo: bottom, constant: -paddingBottom).isActive = true
//            }
//        }
//        if let right = right {
//            if let paddingRight = paddingRight {
//                rightAnchor.constraint(equalTo: right, constant: -paddingRight).isActive = true
//            }
//        }
//        if let width = width {
//            widthAnchor.constraint(equalToConstant: width).isActive = true
//        }
//        if let height = height {
//            heightAnchor.constraint(equalToConstant: height).isActive = true
//        }
//        if let cornerRadius = cornerRadius {
//            self.layer.cornerRadius = cornerRadius
//            self.clipsToBounds = true
//        }
//    }
//}
//
//#Preview{
//    HomePage()
//}




//import UIKit
//
//class HomePage: UIViewController {
//    
//    // MARK: - UI Components
//    
//    private lazy var gradientLayer: CAGradientLayer = {
//        let layer = CAGradientLayer()
//        layer.colors = [
//            UIColor(red: 0.95, green: 0.95, blue: 0.96, alpha: 1.00).cgColor,
//            UIColor(red: 0.5, green: 0.69, blue: 0.52, alpha: 0.80).cgColor
//        ]
//        layer.locations = [0.0, 1.0]
//        return layer
//    }()
//    
//    private let scrollView: UIScrollView = {
//        let sv = UIScrollView()
//        sv.showsVerticalScrollIndicator = false
//        sv.translatesAutoresizingMaskIntoConstraints = false
//        return sv
//    }()
//    
//    private let contentView: UIView = {
//        let view = UIView()
//        view.translatesAutoresizingMaskIntoConstraints = false
//        return view
//    }()
//    
//    private let logoImageView: UIImageView = {
//        let iv = UIImageView()
//        iv.image = UIImage(named: "Logo")
//        iv.contentMode = .scaleAspectFit
//        iv.translatesAutoresizingMaskIntoConstraints = false
//        return iv
//    }()
//    
//    private let welcomeLabel: UILabel = {
//        let lbl = UILabel()
//        lbl.text = "Welcome to REALTOR CEILINGS"
//        lbl.textColor = .darkText
//        lbl.font = UIFont.systemFont(ofSize: 24, weight: .bold)
//        lbl.textAlignment = .center
//        lbl.translatesAutoresizingMaskIntoConstraints = false
//        return lbl
//    }()
//    
//    private let descriptionLabel: UILabel = {
//        let text = UILabel()
//        text.text = "Calculate Ceilings Area, and Estimation Price Based on Ceiling, Hook and Binding types."
//        text.font = UIFont.systemFont(ofSize: 18, weight: .medium)
//        text.textColor = .darkGray
//        text.textAlignment = .center
//        text.numberOfLines = 3
//        text.lineBreakMode = .byWordWrapping
//        text.translatesAutoresizingMaskIntoConstraints = false
//        return text
//    }()
//    
//    private lazy var imageSlider: UICollectionView = {
//        let layout = UICollectionViewFlowLayout()
//        layout.scrollDirection = .horizontal
//        layout.minimumLineSpacing = 0
//        
//        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
//        cv.delegate = self
//        cv.dataSource = self
//        cv.isPagingEnabled = true
//        cv.showsHorizontalScrollIndicator = false
//        cv.backgroundColor = .clear
//        cv.register(ImageSliderCell.self, forCellWithReuseIdentifier: "ImageSliderCell")
//        cv.contentMode = .scaleAspectFit
//        cv.layer.cornerRadius = 10
//        cv.layer.borderColor = UIColor.lightGray.cgColor
//        cv.layer.masksToBounds = true
//        cv.translatesAutoresizingMaskIntoConstraints = false
//        return cv
//    }()
//    
//    private let pageControl: UIPageControl = {
//        let pc = UIPageControl()
//        pc.currentPage = 0
//        pc.numberOfPages = 6
//        pc.currentPageIndicatorTintColor = .AddButton
//        pc.pageIndicatorTintColor = .lightGray
//        pc.translatesAutoresizingMaskIntoConstraints = false
//        return pc
//    }()
//    
//    // Button Container
//    private let buttonsContainer: UIView = {
//        let view = UIView()
//        view.translatesAutoresizingMaskIntoConstraints = false
//        return view
//    }()
//    
//    // Four Buttons
//    private let addButton: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("Place'n Order", for: .normal)
//        button.setTitleColor(.white, for: .normal)
//        button.backgroundColor = .AddButton
//        button.layer.cornerRadius = 18
//        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
//        button.translatesAutoresizingMaskIntoConstraints = false
//        return button
//    }()
//    
//    private let myButton: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("Current Orders", for: .normal)
//        button.setTitleColor(.white, for: .normal)
//        button.backgroundColor = .SavedButton
//        button.layer.cornerRadius = 18
//        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
//        button.translatesAutoresizingMaskIntoConstraints = false
//        return button
//    }()
//    
//    private let completedButton: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("Closed Orders", for: .normal)
//        button.setTitleColor(.white, for: .normal)
//        button.backgroundColor = .CompleteButton
//        button.layer.cornerRadius = 18
//        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
//        button.translatesAutoresizingMaskIntoConstraints = false
//        return button
//    }()
//    
//    private let fourthButton: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("See Plan's", for: .normal)
//        button.setTitleColor(.white, for: .normal)
//        button.backgroundColor = .systemIndigo
//        button.layer.cornerRadius = 18
//        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
//        button.translatesAutoresizingMaskIntoConstraints = false
//        return button
//    }()
//    
//    private let sliderImages = [
//        UIImage(named: "Standard"),
//        UIImage(named: "Vaulted"),
//        UIImage(named: "Tray"),
//        UIImage(named: "Aluminum"),
//        UIImage(named: "Cathedral"),
//        UIImage(named: "Beam")
//    ]
//    
//    private var timer: Timer?
//    private var currentPage = 0
//    
//    // MARK: - Lifecycle
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        setupUI()
//        setupConstraints()
//        setupButtonActions()
//        startAutoSlide()
//    }
//    
//    override func viewDidLayoutSubviews() {
//        super.viewDidLayoutSubviews()
//        gradientLayer.frame = view.bounds
//    }
//    
//    override func viewWillAppear(_ animated: Bool) {
//        super.viewWillAppear(animated)
//        startAutoSlide()
//    }
//    
//    override func viewWillDisappear(_ animated: Bool) {
//        super.viewWillDisappear(animated)
//        stopAutoSlide()
//    }
//    
//    // MARK: - Setup
//    
//    private func setupUI() {
//        // Gradient Background
//        view.layer.insertSublayer(gradientLayer, at: 0)
//        
//        // Add scroll view for content
//        view.addSubview(scrollView)
//        scrollView.addSubview(contentView)
//        
//        // Add all components to content view
//        contentView.addSubview(logoImageView)
//        contentView.addSubview(welcomeLabel)
//        contentView.addSubview(descriptionLabel)
//        contentView.addSubview(imageSlider)
//        contentView.addSubview(pageControl)
//        contentView.addSubview(buttonsContainer)
//        
//        // Add buttons to container
//        buttonsContainer.addSubview(addButton)
//        buttonsContainer.addSubview(myButton)
//        buttonsContainer.addSubview(completedButton)
//        buttonsContainer.addSubview(fourthButton)
//    }
//    
//    private func setupConstraints() {
//        NSLayoutConstraint.activate([
//            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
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
//            logoImageView.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: -35),
//            logoImageView.widthAnchor.constraint(equalToConstant: 70),
//            logoImageView.heightAnchor.constraint(equalToConstant: 70),
//            logoImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 25),
//            
//            welcomeLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 25),
//            welcomeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            welcomeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            
//            descriptionLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 25),
//            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
//            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
//            
//            imageSlider.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 50),
//            imageSlider.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
//            imageSlider.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
//            imageSlider.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.3),
//            
//            pageControl.topAnchor.constraint(equalTo: imageSlider.bottomAnchor, constant: 10),
//            pageControl.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
//            pageControl.heightAnchor.constraint(equalToConstant: 30),
//            
//            buttonsContainer.topAnchor.constraint(equalTo: pageControl.bottomAnchor, constant: 30),
//            buttonsContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
//            buttonsContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
//            buttonsContainer.heightAnchor.constraint(equalToConstant: 160),
//            buttonsContainer.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30),
//            
//            // First row
//            addButton.topAnchor.constraint(equalTo: buttonsContainer.topAnchor, constant: 15),
//            addButton.leadingAnchor.constraint(equalTo: buttonsContainer.leadingAnchor),
//            addButton.widthAnchor.constraint(equalTo: buttonsContainer.widthAnchor, multiplier: 0.48),
//            addButton.heightAnchor.constraint(equalToConstant: 70),
//            
//            myButton.topAnchor.constraint(equalTo: buttonsContainer.topAnchor, constant: 15),
//            myButton.trailingAnchor.constraint(equalTo: buttonsContainer.trailingAnchor),
//            myButton.widthAnchor.constraint(equalTo: buttonsContainer.widthAnchor, multiplier: 0.48),
//            myButton.heightAnchor.constraint(equalToConstant: 70),
//            
//            // Second row
//            completedButton.topAnchor.constraint(equalTo: addButton.bottomAnchor, constant: 20),
//            completedButton.leadingAnchor.constraint(equalTo: buttonsContainer.leadingAnchor),
//            completedButton.widthAnchor.constraint(equalTo: buttonsContainer.widthAnchor, multiplier: 0.48),
//            completedButton.heightAnchor.constraint(equalToConstant: 70),
//            
//            fourthButton.topAnchor.constraint(equalTo: myButton.bottomAnchor, constant: 20),
//            fourthButton.trailingAnchor.constraint(equalTo: buttonsContainer.trailingAnchor),
//            fourthButton.widthAnchor.constraint(equalTo: buttonsContainer.widthAnchor, multiplier: 0.48),
//            fourthButton.heightAnchor.constraint(equalToConstant: 70)
//        ])
//    }
//    
//    private func setupButtonActions() {
//        addButton.addTarget(self, action: #selector(addButtonTapped), for: .touchUpInside)
//        myButton.addTarget(self, action: #selector(savedButtonTapped), for: .touchUpInside)
//        completedButton.addTarget(self, action: #selector(completedButtonTapped), for: .touchUpInside)
//        fourthButton.addTarget(self, action: #selector(fourthButtonTapped), for: .touchUpInside)
//    }
//    
//    private func startAutoSlide() {
//        timer = Timer.scheduledTimer(timeInterval: 3.0, target: self, selector: #selector(autoSlideImages), userInfo: nil, repeats: true)
//    }
//    
//    private func stopAutoSlide() {
//        timer?.invalidate()
//        timer = nil
//    }
//    
//    @objc private func autoSlideImages() {
//        currentPage += 1
//        if currentPage >= sliderImages.count {
//            currentPage = 0
//        }
//        
//        let indexPath = IndexPath(item: currentPage, section: 0)
//        imageSlider.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
//        pageControl.currentPage = currentPage
//    }
//    
//    // MARK: - Button Actions
//    
//    @objc private func addButtonTapped() {
//        let nav = AddNew()
//        nav.modalPresentationStyle = .fullScreen
//        present(nav, animated: true)
//    }
//    
//    @objc private func savedButtonTapped() {
//        let nav = PendingProjectViewController()
//        nav.modalPresentationStyle = .fullScreen
//        present(nav, animated: true)
//    }
//    
//    @objc private func completedButtonTapped() {
//        let nav = CompletedProjectViewController()
//        nav.modalPresentationStyle = .fullScreen
//        present(nav, animated: true)
//    }
//    
//    @objc private func fourthButtonTapped() {
//        // Handle fourth button action
////        let settingsVC = SettingsViewController()
////        settingsVC.modalPresentationStyle = .fullScreen
////        present(settingsVC, animated: true)
//    }
//}
//
//// MARK: - CollectionView Delegate & DataSource
//
//extension HomePage: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        return sliderImages.count
//    }
//    
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageSliderCell", for: indexPath) as! ImageSliderCell
//        cell.imageView.image = sliderImages[indexPath.item]
//        return cell
//    }
//    
//    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
//        return CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
//    }
//    
//    func scrollViewDidScroll(_ scrollView: UIScrollView) {
//        let pageIndex = round(scrollView.contentOffset.x / view.frame.width)
//        currentPage = Int(pageIndex)
//        pageControl.currentPage = currentPage
//    }
//    
//    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
//        stopAutoSlide()
//    }
//    
//    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
//        startAutoSlide()
//    }
//}
//
//// MARK: - Image Slider Cell
//
//class ImageSliderCell: UICollectionViewCell {
//    let imageView: UIImageView = {
//        let iv = UIImageView()
//        iv.contentMode = .scaleAspectFit
//        iv.clipsToBounds = true
//        iv.translatesAutoresizingMaskIntoConstraints = false
//        return iv
//    }()
//    
//    override init(frame: CGRect) {
//        super.init(frame: frame)
//        setupCell()
//    }
//    
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//    
//    private func setupCell() {
//        addSubview(imageView)
//        NSLayoutConstraint.activate([
//            imageView.topAnchor.constraint(equalTo: topAnchor),
//            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
//            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
//            imageView.bottomAnchor.constraint(equalTo: bottomAnchor)
//        ])
//    }
//}
//extension UIView {
//
//    func anchor(top: NSLayoutYAxisAnchor? = nil,
//        left: NSLayoutXAxisAnchor? = nil,
//        bottom: NSLayoutYAxisAnchor? = nil,
//        right: NSLayoutXAxisAnchor? = nil,
//        paddingTop: CGFloat? = 0,
//        paddingLeft: CGFloat? = 0,
//        paddingBottom: CGFloat? = 0,
//        paddingRight: CGFloat? = 0,
//        width: CGFloat? = nil,
//        height: CGFloat? = nil,
//        cornerRadius: CGFloat? = nil
//    ) {
//        translatesAutoresizingMaskIntoConstraints = false
//        if let top = top {
//            topAnchor.constraint(equalTo: top, constant: paddingTop!).isActive = true
//        }
//        if let left = left {
//            leftAnchor.constraint(equalTo: left, constant: paddingLeft!).isActive = true
//        }
//        if let bottom = bottom {
//            if let paddingBottom = paddingBottom {
//                bottomAnchor.constraint(equalTo: bottom, constant: -paddingBottom).isActive = true
//            }
//        }
//        if let right = right {
//            if let paddingRight = paddingRight {
//                rightAnchor.constraint(equalTo: right, constant: -paddingRight).isActive = true
//            }
//        }
//        if let width = width {
//            widthAnchor.constraint(equalToConstant: width).isActive = true
//        }
//        if let height = height {
//            heightAnchor.constraint(equalToConstant: height).isActive = true
//        }
//        if let cornerRadius = cornerRadius {
//            self.layer.cornerRadius = cornerRadius
//            self.clipsToBounds = true
//        }
//    }
//}
extension UIColor{
    static func rgb(red: CGFloat,green: CGFloat ,blue: CGFloat) -> UIColor{
        return UIColor(red: red/255, green: green/255 , blue: blue/255, alpha: 0.72)
    }

    static let mainTop = UIColor.rgb(red: 190, green: 220, blue: 230)
    static let SavedButton = UIColor.rgb(red: 128, green: 0, blue: 0)
    static let CompleteButton = UIColor.rgb(red: 201, green: 139, blue: 14)
    static let AddButton = UIColor.rgb(red: 80, green: 135, blue: 110)
    static let SavedProjectContainer = UIColor.rgb(red: 83, green: 75, blue: 61)
    static let TextField = UIColor.rgb(red: 158, green: 203, blue: 212)
    static let SavedField = UIColor.rgb(red: 254, green: 254, blue: 254)
    static let mainBackground = UIColor(red: 0.08, green: 0.13, blue: 0.19, alpha: 1.0)

}
//#Preview {
//    HomePage()
//}

import UIKit

class HomePage: UIViewController {
    
    // MARK: - UI Components
    
    private lazy var gradientLayer: CAGradientLayer = {
        let layer = CAGradientLayer()
        layer.colors = [
            UIColor(red: 0.95, green: 0.98, blue: 1.00, alpha: 1.00).cgColor, // Light blue
            UIColor(red: 0.7, green: 0.85, blue: 0.9, alpha: 1.00).cgColor // Soft teal
        ]
        layer.locations = [0.0, 1.0]
        return layer
    }()
    
    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.showsVerticalScrollIndicator = false
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let logoImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(named: "Logo")
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let welcomeLabel: UILabel = {
        let lbl = UILabel()
        lbl.text = "Welcome to REALTOR CEILINGS"
        lbl.textColor = UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 1.0) // Dark gray
        lbl.font = UIFont(name: "Avenir-Bold", size: 26)
        lbl.textAlignment = .center
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()
    
    private let descriptionLabel: UILabel = {
        let text = UILabel()
        text.text = "Calculate Ceilings Area, and Estimation Price Based on Ceiling, Hook and Binding types."
        text.font = UIFont(name: "Avenir-Medium", size: 18)
        text.textColor = UIColor(red: 0.4, green: 0.4, blue: 0.4, alpha: 1.0) // Medium gray
        text.textAlignment = .center
        text.numberOfLines = 3
        text.lineBreakMode = .byWordWrapping
        text.translatesAutoresizingMaskIntoConstraints = false
        return text
    }()
    
    private lazy var imageSlider: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.delegate = self
        cv.dataSource = self
        cv.isPagingEnabled = true
        cv.showsHorizontalScrollIndicator = false
        cv.backgroundColor = .clear
        cv.register(ImageSliderCell.self, forCellWithReuseIdentifier: "ImageSliderCell")
        cv.layer.cornerRadius = 10
        cv.layer.borderColor = UIColor.lightGray.cgColor
        cv.layer.masksToBounds = true
        cv.translatesAutoresizingMaskIntoConstraints = false
        return cv
    }()
    
    private let pageControl: UIPageControl = {
        let pc = UIPageControl()
        pc.currentPage = 0
        pc.numberOfPages = 6
        pc.currentPageIndicatorTintColor = UIColor(red: 0.9, green: 0.4, blue: 0.4, alpha: 1.0) // Coral
        pc.pageIndicatorTintColor = .lightGray
        pc.translatesAutoresizingMaskIntoConstraints = false
        return pc
    }()
    
    // Button Container
    private let buttonsContainer: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // Four Buttons
    private let addButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Place'n Order", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor(red: 0.2, green: 0.6, blue: 0.8, alpha: 1.0) // Vibrant blue
        button.layer.cornerRadius = 18
        button.titleLabel?.font = UIFont(name: "Avenir-Bold", size: 18)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.2
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 4
        return button
    }()
    
    private let myButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Current Orders", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor(red: 0.3, green: 0.8, blue: 0.4, alpha: 1.0) // Soft green
        button.layer.cornerRadius = 18
        button.titleLabel?.font = UIFont(name: "Avenir-Bold", size: 18)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.2
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 4
        return button
    }()
    
    private let completedButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Closed Orders", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor(red: 0.9, green: 0.5, blue: 0.3, alpha: 1.0) // Coral
        button.layer.cornerRadius = 18
        button.titleLabel?.font = UIFont(name: "Avenir-Bold", size: 18)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.2
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 4
        return button
    }()
    
    private let fourthButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("See Plan's", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor(red: 0.5, green: 0.4, blue: 0.8, alpha: 1.0) // Soft purple
        button.layer.cornerRadius = 18
        button.titleLabel?.font = UIFont(name: "Avenir-Bold", size: 18)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.2
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 4
        return button
    }()
    
    private let sliderImages = [
        UIImage(named: "Standard"),
        UIImage(named: "Vaulted"),
        UIImage(named: "Tray"),
        UIImage(named: "Aluminum"),
        UIImage(named: "Cathedral"),
        UIImage(named: "Beam")
    ]
    
    private var timer: Timer?
    private var currentPage = 0
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupButtonActions()
        startAutoSlide()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        gradientLayer.frame = view.bounds
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        startAutoSlide()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        stopAutoSlide()
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        // Gradient Background
        view.layer.insertSublayer(gradientLayer, at: 0)
        
        // Add scroll view for content
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        // Add all components to content view
        contentView.addSubview(logoImageView)
        contentView.addSubview(welcomeLabel)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(imageSlider)
        contentView.addSubview(pageControl)
        contentView.addSubview(buttonsContainer)
        
        // Add buttons to container
        buttonsContainer.addSubview(addButton)
        buttonsContainer.addSubview(myButton)
        buttonsContainer.addSubview(completedButton)
        buttonsContainer.addSubview(fourthButton)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            logoImageView.topAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.topAnchor, constant: -35),
            logoImageView.widthAnchor.constraint(equalToConstant: 70),
            logoImageView.heightAnchor.constraint(equalToConstant: 70),
            logoImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 25),
            
            welcomeLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 25),
            welcomeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            welcomeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            descriptionLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 25),
            descriptionLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
            
            imageSlider.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 50),
            imageSlider.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            imageSlider.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            imageSlider.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.3),
            
            pageControl.topAnchor.constraint(equalTo: imageSlider.bottomAnchor, constant: 10),
            pageControl.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            pageControl.heightAnchor.constraint(equalToConstant: 30),
            
            buttonsContainer.topAnchor.constraint(equalTo: pageControl.bottomAnchor, constant: 30),
            buttonsContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            buttonsContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            buttonsContainer.heightAnchor.constraint(equalToConstant: 160),
            buttonsContainer.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -30),
            
            // First row
            addButton.topAnchor.constraint(equalTo: buttonsContainer.topAnchor, constant: 15),
            addButton.leadingAnchor.constraint(equalTo: buttonsContainer.leadingAnchor),
            addButton.widthAnchor.constraint(equalTo: buttonsContainer.widthAnchor, multiplier: 0.48),
            addButton.heightAnchor.constraint(equalToConstant: 70),
            
            myButton.topAnchor.constraint(equalTo: buttonsContainer.topAnchor, constant: 15),
            myButton.trailingAnchor.constraint(equalTo: buttonsContainer.trailingAnchor),
            myButton.widthAnchor.constraint(equalTo: buttonsContainer.widthAnchor, multiplier: 0.48),
            myButton.heightAnchor.constraint(equalToConstant: 70),
            
            // Second row
            completedButton.topAnchor.constraint(equalTo: addButton.bottomAnchor, constant: 20),
            completedButton.leadingAnchor.constraint(equalTo: buttonsContainer.leadingAnchor),
            completedButton.widthAnchor.constraint(equalTo: buttonsContainer.widthAnchor, multiplier: 0.48),
            completedButton.heightAnchor.constraint(equalToConstant: 70),
            
            fourthButton.topAnchor.constraint(equalTo: myButton.bottomAnchor, constant: 20),
            fourthButton.trailingAnchor.constraint(equalTo: buttonsContainer.trailingAnchor),
            fourthButton.widthAnchor.constraint(equalTo: buttonsContainer.widthAnchor, multiplier: 0.48),
            fourthButton.heightAnchor.constraint(equalToConstant: 70)
        ])
    }
    
    private func setupButtonActions() {
        addButton.addTarget(self, action: #selector(addButtonTapped), for: .touchUpInside)
        myButton.addTarget(self, action: #selector(savedButtonTapped), for: .touchUpInside)
        completedButton.addTarget(self, action: #selector(completedButtonTapped), for: .touchUpInside)
        fourthButton.addTarget(self, action: #selector(fourthButtonTapped), for: .touchUpInside)
    }
    
    private func startAutoSlide() {
        timer = Timer.scheduledTimer(timeInterval: 3.0, target: self, selector: #selector(autoSlideImages), userInfo: nil, repeats: true)
    }
    
    private func stopAutoSlide() {
        timer?.invalidate()
        timer = nil
    }
    
    @objc private func autoSlideImages() {
        currentPage += 1
        if currentPage >= sliderImages.count {
            currentPage = 0
        }
        
        let indexPath = IndexPath(item: currentPage, section: 0)
        imageSlider.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
        pageControl.currentPage = currentPage
    }
    
    // MARK: - Button Actions
    
    @objc private func addButtonTapped() {
        let nav = AddNew()
        nav.modalPresentationStyle = .fullScreen
        present(nav, animated: true)
    }
    
    @objc private func savedButtonTapped() {
        let nav = PendingProjectViewController()
        nav.modalPresentationStyle = .fullScreen
        present(nav, animated: true)
    }
    
    @objc private func completedButtonTapped() {
        let nav = CompletedProjectViewController()
        nav.modalPresentationStyle = .fullScreen
        present(nav, animated: true)
    }
    
//    @objc func seePlansTapped() {
//    }
    @objc private func fourthButtonTapped() {
        let plansVC = PlansViewController()
        
        if let navController = self.navigationController {
            navController.pushViewController(plansVC, animated: true)
        } else {
            // Fallback: present modally if no navigation controller exists
            plansVC.modalPresentationStyle = .fullScreen
            self.present(plansVC, animated: true)
        }
    }
//    @objc private func fourthButtonTapped() {
//        let plansVC = PlansViewController()
//        navigationController?.pushViewController(plansVC, animated: true)
//        // Handle fourth button action
//    }
}

// MARK: - CollectionView Delegate & DataSource

extension HomePage: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return sliderImages.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ImageSliderCell", for: indexPath) as! ImageSliderCell
        cell.imageView.image = sliderImages[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let pageIndex = round(scrollView.contentOffset.x / view.frame.width)
        currentPage = Int(pageIndex)
        pageControl.currentPage = currentPage
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        stopAutoSlide()
    }
    
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        startAutoSlide()
    }
}

// MARK: - Image Slider Cell

class ImageSliderCell: UICollectionViewCell {
    let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupCell() {
        addSubview(imageView)
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
}




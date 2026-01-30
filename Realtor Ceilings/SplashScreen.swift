import UIKit

class SplashScreen: UIViewController{
    override func viewDidLoad(){
        super.viewDidLoad()
        view.backgroundColor = .white
        let logoImageView = UIImageView()
        logoImageView.image = UIImage(named: "Logo")
        logoImageView.contentMode = .scaleAspectFit
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        
        
        view.addSubview(logoImageView)
        
        NSLayoutConstraint.activate([
            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoImageView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 150),
            logoImageView.heightAnchor.constraint(equalToConstant: 150)
        ])
        
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0){
            let homeScreen = HomePage()
            homeScreen.modalPresentationStyle = .fullScreen
            self.present(homeScreen, animated: true)
        }
    }
}

#Preview{
    SplashScreen()
}

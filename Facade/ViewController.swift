//
//  ViewController.swift
//  Facade
//
//  Created by Andreas Gomes Marchi on 03/11/25.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var imageView: UIImageView!
    
    let imageURLString = "https://cdn.awsli.com.br/800x800/229/229111/produto/346762626/1-tgg1vtswva.png"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // 1 - Complex Interface
        //LoadImage()
        
        // 2 - Facade
        //Facade().setImage(imageView: imageView, url: imageURLString)
        
        // 3 - Extension
        imageView.setImageFrom(url: imageURLString)
    }
    
    func LoadImage() {
        Task {
            let imageLoader = ImageLoader()
            let image = await imageLoader.downLoadImage(url: imageURLString)
            imageView.image = image
        }
    }
}

struct ImageLoader {
    func downLoadImage(url: String) async -> UIImage? {
        guard let url = URL(string: url) else { return nil }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            return UIImage(data: data)
        } catch let error {
            print(error.localizedDescription)
        }
     
        return nil
    }
}

@MainActor
struct Facade {
    func setImage(imageView: UIImageView, url: String) {
        Task {
            let imageLoader = ImageLoader()
            let image = await imageLoader.downLoadImage(url: url)
            imageView.image = image
        }
    }
}

extension UIImageView {
    func setImageFrom(url: String) {
        Task {
            let imageLoader = ImageLoader()
            let image = await imageLoader.downLoadImage(url: url)
            self.image = image
        }
    }
}

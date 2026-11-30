import UIKit
import SnapKit

class StoryViewController: UIViewController {
    
    private var story : Story?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
        setupConstraints()
        
    }
    
    func setupViews() {
        view.backgroundColor = .systemPink
    }
    
    func setupConstraints() {
        
    }
    
    func update (_ story: Story) {
        self.story = story
    }
    
    
}
 

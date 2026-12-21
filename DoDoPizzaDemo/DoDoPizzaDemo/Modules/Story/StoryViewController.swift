import UIKit
import SnapKit

final class StoryViewController: UIViewController {
//MARK: - Properties
    private var story : Story?
    
//MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        setupConstraints()
    }
}

//MARK: - Update UI
extension StoryViewController {
    func update (_ story: Story) {
        self.story = story
    }
}

//MARK: - Layout
extension StoryViewController {
    //1
    private func setupViews() {
        view.backgroundColor = .systemPink
    }
    //2
    private func setupConstraints() {
    }
}






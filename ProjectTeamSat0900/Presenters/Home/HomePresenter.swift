import Foundation

protocol HomePresenterProtocol {
    func viewDidLoad()
}

final class HomePresenter: HomePresenterProtocol {

    // MARK: - Properties

    private weak var view: HomeViewProtocol?

    // MARK: - Init

    init(view: HomeViewProtocol) {
        self.view = view
    }

    // MARK: - HomePresenterProtocol

    func viewDidLoad() {
        view?.updateUI()
    }
}

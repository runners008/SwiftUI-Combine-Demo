import Foundation
import Combine

class ContentViewModel: ObservableObject {
    @Published var text = "Hi Runn!"
    
    private let service: DogCEOService
    private var disposeBag: Set<AnyCancellable> = .init()
    
    init(service: DogCEOService = .init()) {
        self.service = service
    }
    
    func fetchDog() {
        service.getRandomDog()
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { [weak self] completion in
                self?.handleCompletion(completion)
            }, receiveValue: { [weak self] response in
                self?.handleFetchDogResponse(response)
            }).store(in: &disposeBag)
    }
    
    func buttonTapped() {
        text = "Hello, World!"
    }
}

extension ContentViewModel {
    private func handleCompletion(_ completion: Subscribers.Completion<Error>) {
        switch completion {
        case .finished:
            break
        case .failure(let error):
            print("Error: \(error)")
        }
    }
    
    private func handleFetchDogResponse(_ response: DogCEO.Response) {
        text = response.message
    }
}

//
//  ExploreViewModel.swift
//  FastryDemo
//
//  Created by Yasin Özdemir on 6.10.2025.
//

protocol ExploreViewModelProtocol{
    var exploreViewDelegate : ExploreViewControllerDelegate? {get set}
    
    func viewDidLoad()
    func getBlog(at index: Int) -> Blog
    func numberOfItems() -> Int
    func didSelectItem(at index: Int)
}

final class ExploreViewModel: ExploreViewModelProtocol {
    private let mockDataManager : MockDataManagerProtocol
    weak var exploreViewDelegate : ExploreViewControllerDelegate?
    private var coordinator : ExploreCoordinator
    
    init(mockDataManager: MockDataManagerProtocol = MockDataManager() , coordinator : ExploreCoordinator) {
        self.mockDataManager = mockDataManager
        self.coordinator  =  coordinator
    }
    
    private var blogs : [Blog] = [] {
        didSet{
            exploreViewDelegate?.updateCollectionView()
        }
    }
    
    func viewDidLoad(){
       blogs = mockDataManager.getBlogs()
    }
    
    func numberOfItems() -> Int {
        return blogs.count
    }
    
    func getBlog(at index: Int) -> Blog {
        return blogs[index]
    }
    
    func didSelectItem(at index: Int) {
        coordinator.showBlogDetail(currentIndex: index, blogs: blogs)
    }
}

//
//  PhotosViewModel.swift
//  FirstApp
//
//  Created by Zi Ying Tey on 30/07/2025.
//

import Foundation
import Combine

class PhotosViewModel {
    
    // MARK: - Published Properties
    @Published var photos: [UnsplashPhoto] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var searchText: String = ""
    
    // MARK: - Private Properties
    private let apiService: UnsplashAPIServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    private var currentPage = 1
    private var canLoadMore = true
    private var isSearchMode = false
    
    // MARK: - Initialization
    init(apiService: UnsplashAPIServiceProtocol = UnsplashAPIService()) {
        self.apiService = apiService
        setupSearchBinding()
    }
    
    // MARK: - Public Methods
    func loadPhotos() {
        guard !isLoading && canLoadMore else { return }
        
        isLoading = true
        errorMessage = nil
        
        let publisher: AnyPublisher<[UnsplashPhoto], NetworkError>
        
        if isSearchMode && !searchText.isEmpty {
            publisher = apiService.searchPhotos(query: searchText, page: currentPage, perPage: Constants.UnsplashAPI.defaultPerPage)
                .map { $0.results }
                .eraseToAnyPublisher()
        } else {
            publisher = apiService.fetchPhotos(page: currentPage, perPage: Constants.UnsplashAPI.defaultPerPage)
        }
        
        publisher
            .sink(
                receiveCompletion: { [weak self] completion in
                    DispatchQueue.main.async {
                        self?.isLoading = false
                        if case .failure(let error) = completion {
                            self?.errorMessage = error.localizedDescription
                        }
                    }
                },
                receiveValue: { [weak self] newPhotos in
                    DispatchQueue.main.async {
                        if self?.currentPage == 1 {
                            self?.photos = newPhotos
                        } else {
                            self?.photos.append(contentsOf: newPhotos)
                        }
                        
                        self?.currentPage += 1
                        self?.canLoadMore = newPhotos.count >= Constants.UnsplashAPI.defaultPerPage
                        self?.isLoading = false
                    }
                }
            )
            .store(in: &cancellables)
    }
    
    func refreshPhotos() {
        currentPage = 1
        canLoadMore = true
        photos = []
        loadPhotos()
    }
    
    func searchPhotos(with query: String) {
        searchText = query
        isSearchMode = !query.isEmpty
        refreshPhotos()
    }
    
    func clearSearch() {
        searchText = ""
        isSearchMode = false
        refreshPhotos()
    }
    
    // MARK: - Private Methods
    private func setupSearchBinding() {
        $searchText
            .debounce(for: .milliseconds(500), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] query in
                if !query.isEmpty {
                    self?.searchPhotos(with: query)
                } else if self?.isSearchMode == true {
                    self?.clearSearch()
                }
            }
            .store(in: &cancellables)
    }
} 
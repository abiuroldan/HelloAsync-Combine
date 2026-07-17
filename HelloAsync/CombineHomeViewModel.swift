//
//  CombineHomeViewModel.swift
//  HelloAsync
//
//  Created by Abiú Ramírez Roldán on 16/07/26.
//

import Combine

protocol HomeViewModelProtocol {
    var isLoading: Bool { get }
    var homeData: String { get }
    func getHomeData() async
}

final class CombineHomeViewModel: ObservableObject, HomeViewModelProtocol {
    @Published private(set) var isLoading = false
    @Published private(set) var homeData = ""
    private var remoteAPI = RemoteAPI()
    
    func getHomeData() async {
        isLoading = true
        homeData = await remoteAPI.requestHomeData()
        isLoading = false
    }
}

//
//  HomeViewModel.swift
//  HelloAsync
//
//  Created by Abiú Ramírez Roldán on 16/07/26.
//

import Combine
import SwiftUI

@Observable
class HomeViewModel: HomeViewModelProtocol {
    private(set) var isLoading = false
    private(set) var homeData = ""
    private let remoteAPI = RemoteAPI()
    
    func getHomeData() async {
        isLoading = true
        homeData = await remoteAPI.requestHomeData()
        isLoading = false
    }
}

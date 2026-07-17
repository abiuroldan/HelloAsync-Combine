//
//  RemoteAPI.swift
//  HelloAsync
//
//  Created by Abiú Ramírez Roldán on 16/07/26.
//

protocol RemoteAPIProtocol {
    func requestHomeData() async -> String
}

final class RemoteAPI: RemoteAPIProtocol {
    private let api: homeAPIRequest
    
    init(api: homeAPIRequest = MockDataAPI()) {
        self.api = api
    }
    
    func requestHomeData() async -> String {
        await api.requestHome()
    }
}

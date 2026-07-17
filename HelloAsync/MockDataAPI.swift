//
//  MockDataAPI.swift
//  HelloAsync
//
//  Created by Abiú Ramírez Roldán on 16/07/26.
//

protocol homeAPIRequest {
    func requestHome() async -> String
}

final class MockDataAPI: homeAPIRequest {
    func requestHome() async -> String {
        do {
            try await Task.sleep(nanoseconds: 3_000_000_000)
            return "Home called"
        } catch {
            print("The sleep was cancelled: \(error)")
            return "No data"
        }
    }
}

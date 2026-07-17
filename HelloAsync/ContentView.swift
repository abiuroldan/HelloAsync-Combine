//
//  ContentView.swift
//  HelloAsync
//
//  Created by Abiú Ramírez Roldán on 16/07/26.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = HomeViewModel()
    
    var body: some View {
        VStack {
            if viewModel.isLoading {
                ProgressView()
            } else {
                Text(viewModel.homeData)
            }
        }
        .padding()
        .task {
            await viewModel.getHomeData()
        }
    }
}

#Preview {
    ContentView()
}

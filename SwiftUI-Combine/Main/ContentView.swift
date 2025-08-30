//
//  ContentView.swift
//  SwiftUI-Combine
//
//  Created by Runn Siriphuwanich on 30/8/2568 BE.
//

import SwiftUI
import Combine

struct ContentView: View {
    @ObservedObject var viewModel = ContentViewModel()
    
    var body: some View {
        VStack {
            Image(systemName: "cat")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text(viewModel.text)
            Button("Tap me") {
                viewModel.buttonTapped()
            }

        }
        .padding()
        .onAppear {
            viewModel.fetchDog()
        }
    }
}

#Preview {
    ContentView()
}

//
//  ContentView.swift
//  RideSync
//
//  Created by Francis Ibok on 12/10/2025.
//

import SwiftUI
import MapKit

struct ContentView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        // San Francisco example
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    var body: some View {
        VStack {
            Map(coordinateRegion: $region)
                .frame(height: 300)
            Button("Request Ride") {
                // Mock ride request
                print("Ride requested!")
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .navigationTitle("RideSync")
    }
    
    struct ContentView_Previews: PreviewProvider {
        static var previews: some View {
            ContentView()
        }
    }
}

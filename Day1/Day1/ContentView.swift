//
//  ContentView.swift
//  Day1
//
//  Created by Moaz on 30/05/2026.
//

import SwiftUI
import MapKit

struct ContentView: View {
    @State private var region = MKMapRect(origin: MKMapPoint(x: 10.0, y: 20.0), size: MKMapSize(width: 150, height: 150))
    
    @State private var text = ""
    @State private var textFieldText = ""
    
    var body: some View {
        ZStack {
            VStack {
                GeometryReader {geo in
                    Map(mapRect: $region)
                        .frame(height: geo.size.height / 2)
                }
                Spacer()
            }
            
            VStack(spacing: 20) {

                Image(uiImage: UIImage(named: "pyramids")!)
                    .resizable()
                    .frame(width: 100, height: 100)
                    .clipShape(Circle())
                    .shadow(radius: 10)
                    .overlay {
                        Circle()
                            .stroke()
                }
                Text(text.isEmpty ? "Welcome" : text.lowercased())
                    .font(.title)
                    .bold()
                    .foregroundColor(.red)
                    
                HStack {
                    Text("Park State")
                        .font(.title3)
                    
                    Spacer()
                    
                    Text("Park City")
                        .font(.title3)
                }
                
                TextField("Hi", text: $textFieldText)
                    .padding()
                    .foregroundColor(.white)
                    .background {
                        Capsule()
                            .foregroundColor(.gray)
                    }
                    .submitLabel(.done)
                    .onSubmit {
                        text = textFieldText
                    }
      
                Button("Save") {
                    text = textFieldText
                }.buttonStyle(.borderedProminent)
                    
            }
            .offset(y: 100)
//            .padding(EdgeInsets(top: 80, leading: 15, bottom: 80, trailing: 15))
            
        }.ignoresSafeArea()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

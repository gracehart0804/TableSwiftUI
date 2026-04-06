//
//  ContentView.swift
//  TableSwiftUI
//
//  Created by Hartman, Grace on 3/25/26.
//

import SwiftUI
import MapKit

// data set
let data = [
    Item(name: "'Happy Single Wink' Dahlia", location: "Near the Star Pond", scientificName:"Dahlia x hortensis", desc: "This is a hybrid single-flowered dahlia featuring a single layer of petals that transition from bright yellow to a rosy pink.",funFact:"Because of its wide open center, its known as a pollinator magnet that acts like a landing pad for bees.", lat: 48.5639, long: -123.4696, imageName: "dahlia"),
    Item(name: "'Scentimental' Rose", location: "Rose Garden",scientificName:"Rosa 'WEKplumbux'", desc: "This unique flower stood out for its striped appearance, its vibrant pink and white petals were different on each bloom.",funFact:"The striped pattern is determined by the weather when the bud is forming.", lat: 48.5636, long: -123.4688, imageName: "scentimental"),
    Item(name: "'Chicago Peace' Rose", location: "Rose Garden",scientificName:"Rosa 'Chicago Peace'", desc: "With its soft yellow and pink blended ruffled petals, this large bloom is a natural mutation of the 'Peace' rose.",funFact:"It was discovered by a gardener in Chicago who noticed one branch of a regular 'Peace' rose was growing much darker, richer colors.", lat: 48.5633, long: -123.4684, imageName: "chicagopeace"),
    Item(name: "'Eye-Catcher' Daylily", location: "East side of the Concert Lawn",scientificName:"Hemerocallis 'Eye-Catcher'", desc: "This elegant lily reminded me of the magical flower from the movie Tangled, with its violet center and creamy white petals. ",funFact:"Each individual flower only blooms for exactly one day, but the plant produces so many buds that it stays colorful for weeks.", lat: 48.5645, long: -123.4702, imageName: "daylily"),
    Item(name: "'Westerland' Rose", location: "Rose Garden",scientificName:"Rosa 'KORwest'", desc: "This rose features large apricot and orangey toned petals, that blend to be a beautiful sunset color.",funFact:"This rose is extremely tough and can handle colder weather better than almost any other apricot-colored rose.", lat: 48.5630, long: -123.4685, imageName: "westerland"),
    Item(name: "'Bewitched' Rose", location: "Rose Garden",scientificName:"Rosa 'Bewitched'", desc: "This classic rose is a solid phlox-pink color that contrasts beautifully from the dark green foliage it blooms from.",funFact:"It was named in 1967 as a tribute to the popular TV show Bewitched, capturing the magical bright pink of the era.", lat: 48.5630, long: -123.4691, imageName: "bewitched"),
    Item(name: "'Love' Rose", location: "Rose Garden",scientificName:"Rosa 'JACpico'", desc: "This bi-color rose features bright bold pink petals in the center, fading to light pink and white petals on the outer edge. It is a prize winning grandiflora rose known for its elegant growth and spicy fragrance.",funFact:"The high-contrast on the back of the petals makes the pink parts look like they are floating when viewed from a distance.", lat: 48.5633, long: -123.4692, imageName: "love")
]
    struct Item: Identifiable {
        let id = UUID()
        let name: String
        let location: String
        let scientificName: String
        let desc: String
        let funFact: String
        let lat: Double
        let long: Double
        let imageName: String
    }


struct ContentView: View {
    let locations = ["All"] + Array(Set(data.map { $0.location })).sorted()
    @State private var selectedLocation = "All"

    var filteredData: [Item] {
        if selectedLocation == "All" {
            return data
        } else {
        return data.filter { $0.location == selectedLocation }
        }
    }//end filteredData
    
    @State private var region = MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 48.5635, longitude: -123.4695), span: MKCoordinateSpan(latitudeDelta: 0.0025, longitudeDelta: 0.0025))
    
    
    var body: some View {
        NavigationView {
            ZStack {
                // background
                LinearGradient(colors:[Color.pink.opacity(0.2), Color.white], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                
                VStack {
                    
                    // Picker
                    Picker("Location", selection: $selectedLocation) {
                        ForEach(locations, id: \.self) { location in
                            Text(location).tag(location)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    
                    
                    // Flower List
                    List(filteredData, id: \.name) { item in
                        NavigationLink(destination: DetailView(item: item)) {
                            
                            
                            HStack (spacing: 12) {
                                Image(item.imageName)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 60, height: 60)
                                    .clipped()
                                    .cornerRadius(12)
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(item.name)
                                        .font(.headline)
                                    Text(item.location)
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                } // end internal VStack
                                Spacer()
                            } // end HStack
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(
                                        LinearGradient(colors: [Color.white.opacity(0.9), Color.green.opacity(0.3)], startPoint: .topTrailing, endPoint: .bottomTrailing)
                                    )
                                    .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 3)
                                ) //end background of cards
                            .padding(.vertical, 5)
                        } // end NavigationLink
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                    } // end List
                    .listRowInsets(EdgeInsets())
                     .scrollContentBackground(.hidden)
                   .background (Color.clear)
                    
                    
                    Map(coordinateRegion: $region, annotationItems: data) { item in
                        MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: item.lat, longitude: item.long)) {
                            Image(systemName: "mappin.circle.fill")
                                .foregroundColor(.red)
                                .font(.title)
                                .overlay(
                                    Text(item.name)
                                        .font(.subheadline)
                                        .foregroundColor(.black)
                                        .fixedSize(horizontal: true, vertical: false)
                                        .offset(y: 25)
                                )
                        }
                    } // end map
                    .frame(height: 300)
                    .padding(.bottom, -30)
                    
                } // end VStack
            } // end ZStack
        .listStyle(PlainListStyle())
                .navigationTitle("Butchart Flowers")

        } // end NavigationView
} // end body
} // end ContentView

struct DetailView: View {
    @State private var region: MKCoordinateRegion
         
         init(item: Item) {
             self.item = item
             _region = State(initialValue: MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: item.lat, longitude: item.long), span: MKCoordinateSpan(latitudeDelta: 0.0025, longitudeDelta: 0.0025)))
         }
    
    
       let item: Item
               
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.pink.opacity(0.2), Color.white], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
        
            VStack (spacing: 5){
            Image(item.imageName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(maxWidth: 200)
                .cornerRadius(20)
                .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 5)
            Text("Location: \(item.location)")
                .font(.headline)
            Text("Scientific Name: \(item.scientificName)")
                .font(.body)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            Text("Description: \(item.desc)")
                .font(.body)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            Text("Fun Fact: \(item.funFact)")
                .font(.body)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            
            Map(coordinateRegion: $region, annotationItems: [item]) { item in
                MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: item.lat, longitude: item.long)) {
                    Image(systemName: "mappin.circle.fill")
                        .foregroundColor(.red)
                        .font(.title)
                        .overlay(
                            Text(item.name)
                                .font(.subheadline)
                                .foregroundColor(.black)
                                .fixedSize(horizontal: true, vertical: false)
                                .offset(y: 25)
                        )
                }
            } // end Map
            .frame(height: 300)
            .padding(.bottom, -60)
            
        } // end VStack
        .navigationTitle(item.name)
        Spacer()
    } // end ZStack
        .navigationBarTitleDisplayMode(.inline)
        
        } // end body
     } // end DetailView





#Preview {
    ContentView()
}

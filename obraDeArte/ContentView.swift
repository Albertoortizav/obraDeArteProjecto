//
//  ContentView.swift
//  obraDeArte
//
//  Created by Alberto Ortiz zavaleta on 18/01/26.
//

import SwiftUI



import SwiftUI



struct ContentView: View {



    @State var listaObrasArte = ObraDeArte.listaObras



    var body: some View {

           TabView {
               VistaGaleria(listaObras: $listaObrasArte)

                  .tabItem {

                      Label("Galería", systemImage: "photo")

                  }



               GraficaGaleria()

                  .tabItem {

                      Label("Gráficas", systemImage: "chart.bar")

                  }

       }

    }

}



#Preview {

       ContentView()

}



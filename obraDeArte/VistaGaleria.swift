//
//  VistaGaleria.swift
//  obraDeArte
//
//  Created by Alberto Ortiz zavaleta on 18/01/26.
//
import SwiftUI

struct VistaGaleria: View {
    @Binding var listaObras: [ObraDeArte]

    var body: some View {
        NavigationView {
            ScrollView {
                ForEach($listaObras) { $obra in
                    NavigationLink(destination: ObraVistaDetalle(obra: $obra)) {
                        VStack {
                            Text(obra.titulo)
                                .font(.title3)
                                .foregroundStyle(.black)
                                .fontWeight(.bold)
                            Image(obra.imagen)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 300)
                                .padding()
                                .border(Color.black)
                            Text("artista: \(obra.artista)")
                                .font(.caption)
                                .foregroundStyle(Color .gray)
                
                            Divider()
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Galería de Arte")
        }
    }
}

#Preview {
    VistaGaleria(listaObras: .constant(ObraDeArte.listaObras))
}

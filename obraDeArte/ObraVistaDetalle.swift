import SwiftUI

struct ObraVistaDetalle: View {

    @Binding var obra: ObraDeArte
    @State private var escalaActual: CGFloat = 1.0
    @State var imagenAmpliada = false

    var body: some View {
        VStack {
            Text(obra.titulo)
                .font(.title)
                .padding(.top, 30)

            Text("Artista: " + obra.artista)
                .font(.headline)
                .padding(.top)

            Text("Técnica: " + obra.tecnica)
                .font(.body)

            ScrollView([.horizontal, .vertical]) {
                Image(obra.imagen)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300 * escalaActual)
                    .padding()
                    .border(Color.black)
                    .onTapGesture(count: 2) {
                        withAnimation(.easeInOut(duration: 0.7)) {
                            if imagenAmpliada {
                                escalaActual = 1.0
                            } else {
                                escalaActual = 2.0
                            }
                            imagenAmpliada.toggle()
                        }
                    }
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    ObraVistaDetalle(obra: .constant(ObraDeArte.listaObras[0]))
}

//
//  GraficaGaleria.swift
//  obraDeArte
//
//  Created by Alberto Ortiz zavaleta on 18/01/26.
//

import SwiftUI
import Charts

struct GraficaGaleria: View {

    @State var resultadosGaleria = ResultadosGaleria.datosEjemplo

    var body: some View {
        VStack {
            Text("Ingresos y Egresos")
                .font(.largeTitle)
                .fontWeight(.semibold)
                .padding(.top, 20)

            ScrollView([.horizontal]) {
                Chart {
                    ForEach(resultadosGaleria) { montos in
                        // Línea de Ingresos
                        LineMark(
                            x: .value("Mes", montos.mes),
                            y: .value("Monto", montos.montoIngresos),
                            series: .value("Tipo", "Ingresos")
                        )
                        .foregroundStyle(.green)
                        .interpolationMethod(.catmullRom)
                        .symbol(Circle())
                        .symbolSize(60)
                        
                        // Línea de Egresos
                        LineMark(
                            x: .value("Mes", montos.mes),
                            y: .value("Monto", montos.montoEgresos),
                            series: .value("Tipo", "Egresos")
                        )
                        .foregroundStyle(.red)
                        .interpolationMethod(.catmullRom)
                        .symbol(Circle())
                        .symbolSize(60)
                    }
                }
                .chartYAxisLabel("Monto")
                .chartXAxisLabel("Mes")
                .chartYAxis {
                    AxisMarks(position: .leading) 
                }
                .chartYScale(domain: 0...45_000)
                .frame(width: 600, height: 600)
                .padding()
                .border(Color.black)
            }

            HStack(spacing: 16) {
                Label("Ingresos", systemImage: "circle.fill")
                    .foregroundStyle(.green)
                Label("Egresos", systemImage: "circle.fill")
                    .foregroundStyle(.red)
            }
            .font(.caption)
            .padding(.bottom)
        }
    }
}

#Preview {
    GraficaGaleria()
}

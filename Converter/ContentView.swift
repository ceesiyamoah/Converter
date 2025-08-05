//
//  ContentView.swift
//  Converter
//
//  Created by Cyril Yamoah on 05/08/2025.
//

import SwiftUI

struct ContentView: View {
    @FocusState private var isValueFocused:Bool
    @State private var baseUnit: String = "Celcius"
    @State private var targetUnit: String = "Fahrenheit"
    @State private var valueToConvert: Double = 0
    var convertedValue: Double{
        var baseValue: Double = 0.0
        switch baseUnit {
        case "Celcius":
            baseValue = valueToConvert
        case "Fahrenheit":
            baseValue = (valueToConvert - 32) * 5 / 9
        case "Kelvin":
            baseValue = valueToConvert - 273.15
        default:
            break
        }
        var valueToReturn=0.00
        if baseUnit != targetUnit {
            switch targetUnit {
                case "Celcius":
                valueToReturn = baseValue
            case "Fahrenheit":
                valueToReturn = baseValue * 9 / 5 + 32
            case "Kelvin":
                valueToReturn = baseValue + 273.15
            default:
                break
            }
        }
        return valueToReturn
        
    }
    
  

    let units: [String] = ["Celcius", "Fahrenheit", "Kelvin"]
    var body: some View {
        NavigationStack {
            Form {

                Section("Unit to change") {
                    Picker("Base Unit", selection: $baseUnit) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Unit to get") {
                    Picker("Target Unit", selection: $targetUnit) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Value") {
                    TextField(
                        "Value to convert",
                        value: $valueToConvert,
                        format: .number
                    )
                    .keyboardType(.decimalPad)
                    .focused($isValueFocused)
                }
                
                Section("Results"){
                    Text(convertedValue.formatted(.number.precision(.fractionLength(2))))
                        
                }
                

            }
            .navigationTitle("Converter")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                if isValueFocused{
                    Button("Done"){
                        isValueFocused = false
                    }
                }
            }
        }

    }
}

#Preview {
    ContentView()
}

//
//  bmi_calculator.swift
//  bsizetip
//
//  Created by OlegS on 29.08.2025.
//

internal func bmiFormula(weight: Int, height: Int) -> Double {
    let dheight = Double(height)
    let dweight = Double(weight)
    
    let heightM = dheight / 100.0
    
    return dweight / (heightM * heightM)
}

internal enum BMICalculator {
    case bmiIndex(height: Int, weight: Int)
    case random
    
    internal func calculate() -> Double {
        switch self {
        case .bmiIndex(let weight, let height):
            return bmiFormula(weight: weight, height: height)
            
        case .random:
            let randomHeight = Int.random(in: 150...200)
            let randomWeight = Int.random(in: 45...120)
            
            return bmiFormula(weight: randomWeight, height: randomHeight)
        }
    }
}

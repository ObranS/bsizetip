//
//  bsize.swift
//  bsizetip
//
//  Created by OlegS on 29.08.2025.
//

public struct BBodyParam {
    public let height: Int
    public let weight: Int
    
    public init(height: Int, weight: Int) {
        self.height = height
        self.weight = weight
    }
}

public enum BSize: CaseIterable {
    case S, M, L, XL, XXL
    
    internal static func fromBMI(bmiCalculator: BMICalculator) -> BSize {
        
        switch bmiCalculator.calculate() {
        case ..<18.5:
            return .S
            
        case 18.5..<24.9:
            return .M
            
        case 25.0..<29.9:
            return .L
            
        default:
            return .XL
        }
    }
}

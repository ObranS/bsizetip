//
//  bsizetip_impl.swift
//  bsizetip
//
//  Created by OlegS on 29.08.2025.
//

internal class BSizeTipImpl {
    
    internal class func calculateByBMI(bodySize: BBodyParam) -> BSize {
        return .fromBMI(
            bmiCalculator:
                    .bmiIndex(height: bodySize.height, weight: bodySize.weight))
    }
    
    internal class func random() -> BSize {
        return .fromBMI(bmiCalculator: .random)
    }
}

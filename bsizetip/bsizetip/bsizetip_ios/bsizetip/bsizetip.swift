//
//  bsizetip.swift
//  bsizetip
//
//  Created by OlegS on 29.08.2025.
//

import Foundation

public class BSizeTip {
    
    public init() {}
    
    public func calculateByBMI(bodySize: BBodyParam) -> BSize {
        return BSizeTipImpl.calculateByBMI(bodySize: bodySize)
    }
    
    public func random() -> BSize {
        return BSizeTipImpl.random()
    }
}

package com.bsizetip

class BSizeTip {
    
    fun calculateByBMI(bodySize: BBodyParam): BSize {
        return BSizeTipImpl.calculateByBMI(bodySize)
    }
    
    fun random(): BSize {
        return BSizeTipImpl.random()
    }
}
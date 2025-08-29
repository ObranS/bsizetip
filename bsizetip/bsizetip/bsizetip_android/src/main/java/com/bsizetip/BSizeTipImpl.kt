package com.bsizetip

internal class BSizeTipImpl {
    companion object {
        internal fun calculateByBMI(bodySize: BBodyParam): BSize {
            return BSize.fromBMI(
                BMICalculator.BMIIndex(height = bodySize.height, weight = bodySize.weight)
            )
        }

        internal fun random(): BSize {
            return BSize.fromBMI(BMICalculator.RandomBMI)
        }
    }
}
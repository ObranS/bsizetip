package com.bsizetip

enum class BSize {
    S, M, L, XL, XXL;

    companion object {
        internal fun fromBMI(bmiCalculator: BMICalculator): BSize {
            return when (val bmi = bmiCalculator.calculate()) {
                in Double.MIN_VALUE..18.5 -> S
                in 18.5..<25.0 -> M
                in 25.0..<30.0 -> L
                else -> XL
            }
        }
    }
}
package com.bsizetip

import kotlin.random.Random

internal fun bmiFormula(weight: Int, height: Int): Double {
    val dheight = height.toDouble()
    val dweight = weight.toDouble()

    val heightM = dheight / 100.0

    return dweight / (heightM * heightM)
}

internal sealed class BMICalculator {
    data class BMIIndex(val height: Int, val weight: Int) : BMICalculator()
    object RandomBMI : BMICalculator()

    internal fun calculate(): Double {
        return when (this) {
            is BMIIndex -> bmiFormula(weight, height)
            is RandomBMI -> {
                val randomHeight = Random.nextInt(150, 201)
                val randomWeight = Random.nextInt(45, 121)
                bmiFormula(randomWeight, randomHeight)
            }
        }
    }
}
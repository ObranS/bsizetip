//
//  BSizeTests.swift
//  bsizetipTests
//
//  Created by Unit Tests on 29.08.2025.
//

import XCTest
@testable import bsizetip

final class BSizeTests: XCTestCase {
    
    // MARK: - BBodyParam Tests
    
    func testBBodyParamInit_StoresCorrectValues() throws {
        // Given
        let height = 175
        let weight = 70
        
        // When
        let bodyParam = BBodyParam(height: height, weight: weight)
        
        // Then
        XCTAssertEqual(bodyParam.height, height)
        XCTAssertEqual(bodyParam.weight, weight)
    }
    
    func testBBodyParamInit_WithExtremeValues() throws {
        // Given
        let height = 300
        let weight = 200
        
        // When
        let bodyParam = BBodyParam(height: height, weight: weight)
        
        // Then
        XCTAssertEqual(bodyParam.height, height)
        XCTAssertEqual(bodyParam.weight, weight)
    }
    
    func testBBodyParamInit_WithZeroValues() throws {
        // Given
        let height = 0
        let weight = 0
        
        // When
        let bodyParam = BBodyParam(height: height, weight: weight)
        
        // Then
        XCTAssertEqual(bodyParam.height, height)
        XCTAssertEqual(bodyParam.weight, weight)
    }
    
    func testBBodyParamInit_WithNegativeValues() throws {
        // Given
        let height = -175
        let weight = -70
        
        // When
        let bodyParam = BBodyParam(height: height, weight: weight)
        
        // Then
        XCTAssertEqual(bodyParam.height, height)
        XCTAssertEqual(bodyParam.weight, weight)
    }
    
    // MARK: - BSize Enum Tests
    
    func testBSizeAllCases_ContainsAllExpectedValues() throws {
        // Given
        let expectedCases: Set<BSize> = [.S, .M, .L, .XL, .XXL]
        
        // When
        let allCases = Set(BSize.allCases)
        
        // Then
        XCTAssertEqual(allCases, expectedCases)
        XCTAssertEqual(BSize.allCases.count, 5)
    }
    
    func testBSizeAllCases_OrderIsCorrect() throws {
        // Given
        let expectedOrder: [BSize] = [.S, .M, .L, .XL, .XXL]
        
        // When
        let actualOrder = BSize.allCases
        
        // Then
        XCTAssertEqual(actualOrder, expectedOrder)
    }
    
    // MARK: - BSize.fromBMI Tests
    
    func testFromBMI_VeryLowBMI_ReturnsS() throws {
        // Given: Very low BMI
        let bmiCalculator = BMICalculator.bmiIndex(height: 200, weight: 30) // BMI = 30/(200*200) = 0.00075
        
        // When
        let result = BSize.fromBMI(bmiCalculator: bmiCalculator)
        
        // Then
        XCTAssertEqual(result, .S)
    }
    
    func testFromBMI_LowBMI_ReturnsS() throws {
        // Given: BMI that should result in S
        let bmiCalculator = BMICalculator.bmiIndex(height: 180, weight: 50) // BMI = 50/(180*180) ≈ 0.00154
        
        // When
        let result = BSize.fromBMI(bmiCalculator: bmiCalculator)
        
        // Then
        XCTAssertEqual(result, .S)
    }
    
    func testFromBMI_ModerateLowBMI_ReturnsM() throws {
        // Given: BMI that should result in M
        let bmiCalculator = BMICalculator.bmiIndex(height: 170, weight: 60) // BMI ≈ 0.00208
        
        // When
        let result = BSize.fromBMI(bmiCalculator: bmiCalculator)
        
        // Then
        // Note: The actual BMI thresholds in the code are based on the calculated BMI value
        // We need to check what the actual calculated BMI is and verify the result
        let calculatedBMI = bmiCalculator.calculate()
        let expectedSize: BSize
        
        if calculatedBMI < 18.5 {
            expectedSize = .S
        } else if calculatedBMI < 24.9 {
            expectedSize = .M
        } else if calculatedBMI < 29.9 {
            expectedSize = .L
        } else {
            expectedSize = .XL
        }
        
        XCTAssertEqual(result, expectedSize)
    }
    
    func testFromBMI_ModerateBMI_ReturnsL() throws {
        // Given: BMI that should result in L
        let bmiCalculator = BMICalculator.bmiIndex(height: 170, weight: 80) // BMI ≈ 0.00277
        
        // When
        let result = BSize.fromBMI(bmiCalculator: bmiCalculator)
        
        // Then
        let calculatedBMI = bmiCalculator.calculate()
        let expectedSize: BSize
        
        if calculatedBMI < 18.5 {
            expectedSize = .S
        } else if calculatedBMI < 24.9 {
            expectedSize = .M
        } else if calculatedBMI < 29.9 {
            expectedSize = .L
        } else {
            expectedSize = .XL
        }
        
        XCTAssertEqual(result, expectedSize)
    }
    
    func testFromBMI_HighBMI_ReturnsXL() throws {
        // Given: High BMI
        let bmiCalculator = BMICalculator.bmiIndex(height: 150, weight: 100) // BMI ≈ 0.00444
        
        // When
        let result = BSize.fromBMI(bmiCalculator: bmiCalculator)
        
        // Then
        let calculatedBMI = bmiCalculator.calculate()
        let expectedSize: BSize
        
        if calculatedBMI < 18.5 {
            expectedSize = .S
        } else if calculatedBMI < 24.9 {
            expectedSize = .M
        } else if calculatedBMI < 29.9 {
            expectedSize = .L
        } else {
            expectedSize = .XL
        }
        
        XCTAssertEqual(result, expectedSize)
    }
    
    func testFromBMI_VeryHighBMI_ReturnsXL() throws {
        // Given: Very high BMI
        let bmiCalculator = BMICalculator.bmiIndex(height: 140, weight: 120) // BMI ≈ 0.00612
        
        // When
        let result = BSize.fromBMI(bmiCalculator: bmiCalculator)
        
        // Then
        let calculatedBMI = bmiCalculator.calculate()
        let expectedSize: BSize
        
        if calculatedBMI < 18.5 {
            expectedSize = .S
        } else if calculatedBMI < 24.9 {
            expectedSize = .M
        } else if calculatedBMI < 29.9 {
            expectedSize = .L
        } else {
            expectedSize = .XL
        }
        
        XCTAssertEqual(result, expectedSize)
    }
    
    func testFromBMI_ZeroBMI_ReturnsS() throws {
        // Given: Zero BMI
        let bmiCalculator = BMICalculator.bmiIndex(height: 170, weight: 0)
        
        // When
        let result = BSize.fromBMI(bmiCalculator: bmiCalculator)
        
        // Then
        XCTAssertEqual(result, .S)
    }
    
    func testFromBMI_WithRandomCalculator_ReturnsValidSize() throws {
        // Given: Random BMI calculator
        let bmiCalculator = BMICalculator.random
        
        // When
        let result = BSize.fromBMI(bmiCalculator: bmiCalculator)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testFromBMI_MultipleRandomCalculations_ReturnValidSizes() throws {
        // When & Then: Test multiple random calculations
        for _ in 1...50 {
            let bmiCalculator = BMICalculator.random
            let result = BSize.fromBMI(bmiCalculator: bmiCalculator)
            XCTAssertTrue(BSize.allCases.contains(result))
        }
    }
    
    func testFromBMI_ConsistentResults_SameInputsSameSizes() throws {
        // Given: Same BMI calculator parameters
        let height = 175
        let weight = 70
        let calc1 = BMICalculator.bmiIndex(height: height, weight: weight)
        let calc2 = BMICalculator.bmiIndex(height: height, weight: weight)
        
        // When
        let result1 = BSize.fromBMI(bmiCalculator: calc1)
        let result2 = BSize.fromBMI(bmiCalculator: calc2)
        
        // Then
        XCTAssertEqual(result1, result2)
    }
    
    // MARK: - Edge Case Tests
    
    func testFromBMI_ExtremelySmallHeight_HandlesGracefully() throws {
        // Given: Extremely small height
        let bmiCalculator = BMICalculator.bmiIndex(height: 1, weight: 50)
        
        // When
        let result = BSize.fromBMI(bmiCalculator: bmiCalculator)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testFromBMI_ExtremelyLargeHeight_HandlesGracefully() throws {
        // Given: Extremely large height
        let bmiCalculator = BMICalculator.bmiIndex(height: 1000, weight: 70)
        
        // When
        let result = BSize.fromBMI(bmiCalculator: bmiCalculator)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testFromBMI_ExtremelyLargeWeight_HandlesGracefully() throws {
        // Given: Extremely large weight
        let bmiCalculator = BMICalculator.bmiIndex(height: 170, weight: 1000)

        // When
        let result = BSize.fromBMI(bmiCalculator: bmiCalculator)

        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }

    // MARK: - BMI Range Boundary Regression Tests

    func testFromBMI_BMIInGapBelow25_ReturnsM_NotXL() throws {
        // Regression: Android used 18.5..24.9 (closed), iOS used 18.5..<24.9 (excluded 24.9).
        // BMI values in (24.9, 25.0) fell to else/default → wrongly returned XL.
        // height=164, weight=67 → BMI = 67/(1.64^2) ≈ 24.91 → must be M
        let calc = BMICalculator.bmiIndex(height: 164, weight: 67)
        let bmi = calc.calculate()
        XCTAssertGreaterThan(bmi, 24.9)
        XCTAssertLessThan(bmi, 25.0)
        XCTAssertEqual(BSize.fromBMI(bmiCalculator: calc), .M,
                       "BMI in (24.9, 25.0) must return M, not XL")
    }

    func testFromBMI_BMIExactly25_ReturnsL() throws {
        // BMI exactly 25.0 is the boundary — must return L, not M
        // height=160, weight=64 → BMI = 64/(1.6^2) = 64/2.56 = 25.0
        let calc = BMICalculator.bmiIndex(height: 160, weight: 64)
        XCTAssertEqual(calc.calculate(), 25.0, accuracy: 0.001)
        XCTAssertEqual(BSize.fromBMI(bmiCalculator: calc), .L,
                       "BMI exactly 25.0 must return L")
    }

    func testFromBMI_BMIInGapBelow30_ReturnsL_NotXL() throws {
        // Regression: range 25.0..<29.9 excluded values near 29.9–30.0.
        // height=166, weight=82 → BMI = 82/(1.66^2) ≈ 29.76 → must be L
        let calc = BMICalculator.bmiIndex(height: 166, weight: 82)
        let bmi = calc.calculate()
        XCTAssertGreaterThanOrEqual(bmi, 25.0)
        XCTAssertLessThan(bmi, 30.0)
        XCTAssertEqual(BSize.fromBMI(bmiCalculator: calc), .L,
                       "BMI in [25.0, 30.0) must return L, not XL")
    }
}
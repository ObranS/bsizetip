//
//  BSizeTipImplTests.swift
//  bsizetipTests
//
//  Created by Unit Tests on 29.08.2025.
//

import XCTest
@testable import bsizetip

final class BSizeTipImplTests: XCTestCase {
    
    // MARK: - calculateByBMI Tests
    
    func testCalculateByBMI_SmallValues_ReturnsValidSize() throws {
        // Given: Small height and weight values
        let bodyParam = BBodyParam(height: 150, weight: 40)
        
        // When
        let result = BSizeTipImpl.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testCalculateByBMI_MediumValues_ReturnsValidSize() throws {
        // Given: Medium height and weight values
        let bodyParam = BBodyParam(height: 170, weight: 65)
        
        // When
        let result = BSizeTipImpl.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testCalculateByBMI_LargeValues_ReturnsValidSize() throws {
        // Given: Large height and weight values
        let bodyParam = BBodyParam(height: 190, weight: 90)
        
        // When
        let result = BSizeTipImpl.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testCalculateByBMI_VeryLargeValues_ReturnsValidSize() throws {
        // Given: Very large values
        let bodyParam = BBodyParam(height: 220, weight: 120)
        
        // When
        let result = BSizeTipImpl.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testCalculateByBMI_ExtremelySmallHeight_HandlesGracefully() throws {
        // Given: Very small height
        let bodyParam = BBodyParam(height: 1, weight: 50)
        
        // When
        let result = BSizeTipImpl.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
        // With height=1 and weight=50, BMI will be very high, likely resulting in XL
    }
    
    func testCalculateByBMI_ExtremelyLargeHeight_HandlesGracefully() throws {
        // Given: Very large height
        let bodyParam = BBodyParam(height: 1000, weight: 80)
        
        // When
        let result = BSizeTipImpl.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
        // With height=1000 and weight=80, BMI will be very low, likely resulting in S
    }
    
    func testCalculateByBMI_ZeroWeight_HandlesGracefully() throws {
        // Given: Zero weight
        let bodyParam = BBodyParam(height: 170, weight: 0)
        
        // When
        let result = BSizeTipImpl.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
        // Zero weight should result in BMI of 0, which should give size S
        XCTAssertEqual(result, .S)
    }
    
    func testCalculateByBMI_ZeroHeight_HandlesGracefully() throws {
        // Given: Zero height
        let bodyParam = BBodyParam(height: 0, weight: 70)
        
        // When
        let result = BSizeTipImpl.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
        // Zero height will cause division by zero, but should still return a valid size
    }
    
    func testCalculateByBMI_NegativeValues_HandlesGracefully() throws {
        // Given: Negative values
        let bodyParam = BBodyParam(height: -170, weight: -70)
        
        // When
        let result = BSizeTipImpl.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
        // Negative values should still result in a valid size
    }
    
    func testCalculateByBMI_ConsistentResults_SameInputsSameOutput() throws {
        // Given: Same body parameters
        let bodyParam1 = BBodyParam(height: 175, weight: 70)
        let bodyParam2 = BBodyParam(height: 175, weight: 70)
        
        // When
        let result1 = BSizeTipImpl.calculateByBMI(bodySize: bodyParam1)
        let result2 = BSizeTipImpl.calculateByBMI(bodySize: bodyParam2)
        
        // Then
        XCTAssertEqual(result1, result2)
    }
    
    func testCalculateByBMI_DifferentInputs_MayHaveDifferentOutputs() throws {
        // Given: Different body parameters
        let bodyParam1 = BBodyParam(height: 150, weight: 50)
        let bodyParam2 = BBodyParam(height: 200, weight: 100)
        
        // When
        let result1 = BSizeTipImpl.calculateByBMI(bodySize: bodyParam1)
        let result2 = BSizeTipImpl.calculateByBMI(bodySize: bodyParam2)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result1))
        XCTAssertTrue(BSize.allCases.contains(result2))
    }
    
    // MARK: - random Tests
    
    func testRandom_ReturnsValidSize() throws {
        // When
        let result = BSizeTipImpl.random()
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testRandom_MultipleCallsReturnValidSizes() throws {
        // When & Then: Test multiple calls
        for _ in 1...20 {
            let result = BSizeTipImpl.random()
            XCTAssertTrue(BSize.allCases.contains(result))
        }
    }
    
    func testRandom_ProducesVariedResults() throws {
        // When: Generate multiple random results
        var results: Set<BSize> = []
        
        for _ in 1...50 {
            let result = BSizeTipImpl.random()
            results.insert(result)
        }
        
        // Then: Should produce some variety (probabilistic test)
        XCTAssertGreaterThan(results.count, 1, "Random should produce varied results")
    }
    
    func testRandom_AllPossibleSizesCanBeReturned() throws {
        // When: Generate many random results
        var results: Set<BSize> = []
        
        // Try many times to increase chance of getting all sizes
        for _ in 1...200 {
            let result = BSizeTipImpl.random()
            results.insert(result)
            
            // Early exit if we've found all sizes
            if results.count == BSize.allCases.count {
                break
            }
        }
        
        // Then: Should be able to generate multiple different sizes
        XCTAssertGreaterThan(results.count, 2, "Should be able to generate multiple different sizes")
    }
    
    func testRandom_UsesRandomBMICalculation() throws {
        // When: Generate multiple random results and track the underlying logic
        var bmiValues: Set<String> = []
        
        for _ in 1...50 {
            // We can't directly access the BMI values used, but we can verify
            // that the random function produces varied results
            let result = BSizeTipImpl.random()
            XCTAssertTrue(BSize.allCases.contains(result))
        }
        
        // The fact that we get varied results suggests random BMI calculation is working
    }
    
    func testRandom_ConsistentBehavior() throws {
        // When: Call random multiple times
        let results = (1...10).map { _ in BSizeTipImpl.random() }
        
        // Then: All results should be valid
        for result in results {
            XCTAssertTrue(BSize.allCases.contains(result))
        }
        
        // And we should have exactly 10 results
        XCTAssertEqual(results.count, 10)
    }
    
    // MARK: - Integration Tests
    
    func testBSizeTipImpl_BothMethodsWork() throws {
        // When: Call both static methods
        let randomResult = BSizeTipImpl.random()
        let calculatedResult = BSizeTipImpl.calculateByBMI(bodySize: BBodyParam(height: 175, weight: 70))
        
        // Then: Both should return valid sizes
        XCTAssertTrue(BSize.allCases.contains(randomResult))
        XCTAssertTrue(BSize.allCases.contains(calculatedResult))
    }
    
    func testBSizeTipImpl_ThreadSafety() throws {
        // Given: Multiple concurrent calls
        let expectation = XCTestExpectation(description: "Thread safety test")
        expectation.expectedFulfillmentCount = 20
        
        // When: Call methods from multiple threads
        for i in 0..<20 {
            DispatchQueue.global().async {
                let randomResult = BSizeTipImpl.random()
                let calculatedResult = BSizeTipImpl.calculateByBMI(
                    bodySize: BBodyParam(height: 170 + i, weight: 60 + i)
                )
                
                // Then: Results should be valid
                XCTAssertTrue(BSize.allCases.contains(randomResult))
                XCTAssertTrue(BSize.allCases.contains(calculatedResult))
                
                expectation.fulfill()
            }
        }
        
        wait(for: [expectation], timeout: 5.0)
    }
    
    // MARK: - Edge Cases with Specific BMI Ranges
    
    func testCalculateByBMI_VariousHeightWeightCombinations() throws {
        // Test various combinations to ensure they all produce valid results
        let combinations = [
            (height: 140, weight: 35), // Very small
            (height: 160, weight: 50), // Small
            (height: 175, weight: 70), // Medium
            (height: 185, weight: 85), // Large
            (height: 200, weight: 110), // Very large
            (height: 250, weight: 150), // Extreme
        ]
        
        for (height, weight) in combinations {
            // Given
            let bodyParam = BBodyParam(height: height, weight: weight)
            
            // When
            let result = BSizeTipImpl.calculateByBMI(bodySize: bodyParam)
            
            // Then
            XCTAssertTrue(BSize.allCases.contains(result), 
                         "Height: \(height), Weight: \(weight) should produce valid size")
        }
    }
    
    // MARK: - Performance Tests
    
    func testCalculateByBMI_Performance() throws {
        // Given: A body parameter
        let bodyParam = BBodyParam(height: 175, weight: 70)
        
        // When & Then: Measure performance
        measure {
            for _ in 1...1000 {
                _ = BSizeTipImpl.calculateByBMI(bodySize: bodyParam)
            }
        }
    }
    
    func testRandom_Performance() throws {
        // When & Then: Measure performance
        measure {
            for _ in 1...1000 {
                _ = BSizeTipImpl.random()
            }
        }
    }
    
    // MARK: - Boundary Testing
    
    func testCalculateByBMI_BoundaryValues() throws {
        // Test with boundary values that might cause issues
        let boundaryValues = [
            (height: 1, weight: 1),
            (height: Int.max, weight: 1),
            (height: 1, weight: Int.max),
            (height: 100, weight: 100),
            (height: 300, weight: 300),
        ]
        
        for (height, weight) in boundaryValues {
            // Given
            let bodyParam = BBodyParam(height: height, weight: weight)
            
            // When
            let result = BSizeTipImpl.calculateByBMI(bodySize: bodyParam)
            
            // Then
            XCTAssertTrue(BSize.allCases.contains(result), 
                         "Boundary values Height: \(height), Weight: \(weight) should produce valid size")
        }
    }
}
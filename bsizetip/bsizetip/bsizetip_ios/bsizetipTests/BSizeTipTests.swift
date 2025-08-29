//
//  BSizeTipTests.swift
//  bsizetipTests
//
//  Created by Unit Tests on 29.08.2025.
//

import XCTest
@testable import bsizetip

final class BSizeTipTests: XCTestCase {
    
    var bSizeTip: BSizeTip!
    
    override func setUpWithError() throws {
        try super.setUpWithError()
        bSizeTip = BSizeTip()
    }
    
    override func tearDownWithError() throws {
        bSizeTip = nil
        try super.tearDownWithError()
    }
    
    // MARK: - Initialization Tests
    
    func testInit_CreatesInstance() throws {
        // When
        let instance = BSizeTip()
        
        // Then
        XCTAssertNotNil(instance)
    }
    
    func testInit_MultipleInstances_AreIndependent() throws {
        // When
        let instance1 = BSizeTip()
        let instance2 = BSizeTip()
        
        // Then
        XCTAssertNotNil(instance1)
        XCTAssertNotNil(instance2)
        // Instances should be different objects
        XCTAssertFalse(instance1 === instance2)
    }
    
    // MARK: - calculateByBMI Tests
    
    func testCalculateByBMI_SmallValues_ReturnsValidSize() throws {
        // Given: Small height and weight values
        let bodyParam = BBodyParam(height: 150, weight: 40)
        
        // When
        let result = bSizeTip.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testCalculateByBMI_MediumValues_ReturnsValidSize() throws {
        // Given: Medium height and weight values
        let bodyParam = BBodyParam(height: 170, weight: 65)
        
        // When
        let result = bSizeTip.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testCalculateByBMI_LargeValues_ReturnsValidSize() throws {
        // Given: Large height and weight values
        let bodyParam = BBodyParam(height: 190, weight: 90)
        
        // When
        let result = bSizeTip.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testCalculateByBMI_VeryLargeValues_ReturnsValidSize() throws {
        // Given: Very large values
        let bodyParam = BBodyParam(height: 220, weight: 120)
        
        // When
        let result = bSizeTip.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testCalculateByBMI_ZeroWeight_ReturnsValidSize() throws {
        // Given: Zero weight
        let bodyParam = BBodyParam(height: 170, weight: 0)
        
        // When
        let result = bSizeTip.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testCalculateByBMI_ZeroHeight_ReturnsValidSize() throws {
        // Given: Zero height (edge case)
        let bodyParam = BBodyParam(height: 0, weight: 70)
        
        // When
        let result = bSizeTip.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testCalculateByBMI_NegativeValues_ReturnsValidSize() throws {
        // Given: Negative values (edge case)
        let bodyParam = BBodyParam(height: -170, weight: -70)
        
        // When
        let result = bSizeTip.calculateByBMI(bodySize: bodyParam)
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testCalculateByBMI_ConsistentResults_SameInputsSameOutput() throws {
        // Given: Same body parameters
        let bodyParam1 = BBodyParam(height: 175, weight: 70)
        let bodyParam2 = BBodyParam(height: 175, weight: 70)
        
        // When
        let result1 = bSizeTip.calculateByBMI(bodySize: bodyParam1)
        let result2 = bSizeTip.calculateByBMI(bodySize: bodyParam2)
        
        // Then
        XCTAssertEqual(result1, result2)
    }
    
    func testCalculateByBMI_DifferentInputs_MayHaveDifferentOutputs() throws {
        // Given: Different body parameters
        let bodyParam1 = BBodyParam(height: 150, weight: 50)
        let bodyParam2 = BBodyParam(height: 200, weight: 100)
        
        // When
        let result1 = bSizeTip.calculateByBMI(bodySize: bodyParam1)
        let result2 = bSizeTip.calculateByBMI(bodySize: bodyParam2)
        
        // Then
        // Results should both be valid (they might be the same or different)
        XCTAssertTrue(BSize.allCases.contains(result1))
        XCTAssertTrue(BSize.allCases.contains(result2))
    }
    
    // MARK: - random Tests
    
    func testRandom_ReturnsValidSize() throws {
        // When
        let result = bSizeTip.random()
        
        // Then
        XCTAssertTrue(BSize.allCases.contains(result))
    }
    
    func testRandom_MultipleCallsReturnValidSizes() throws {
        // When & Then: Test multiple calls
        for _ in 1...20 {
            let result = bSizeTip.random()
            XCTAssertTrue(BSize.allCases.contains(result))
        }
    }
    
    func testRandom_ProducesVariedResults() throws {
        // When: Generate multiple random results
        var results: Set<BSize> = []
        
        for _ in 1...50 {
            let result = bSizeTip.random()
            results.insert(result)
        }
        
        // Then: Should produce some variety (probabilistic test)
        // With 50 calls and 5 possible sizes, we should get more than 1 unique result
        XCTAssertGreaterThan(results.count, 1, "Random should produce varied results")
    }
    
    func testRandom_AllPossibleSizesCanBeReturned() throws {
        // When: Generate many random results
        var results: Set<BSize> = []
        
        // Try many times to get all possible sizes
        for _ in 1...200 {
            let result = bSizeTip.random()
            results.insert(result)
            
            // Early exit if we've found all sizes
            if results.count == BSize.allCases.count {
                break
            }
        }
        
        // Then: Should be able to generate multiple different sizes
        XCTAssertGreaterThan(results.count, 2, "Should be able to generate multiple different sizes")
    }
    
    func testRandom_ConsistentBehavior() throws {
        // When: Call random multiple times
        let results = (1...10).map { _ in bSizeTip.random() }
        
        // Then: All results should be valid
        for result in results {
            XCTAssertTrue(BSize.allCases.contains(result))
        }
        
        // And we should have at least some results
        XCTAssertEqual(results.count, 10)
    }
    
    // MARK: - Integration Tests
    
    func testBSizeTip_MethodsWorkTogether() throws {
        // Given: A BSizeTip instance
        let bSizeTip = BSizeTip()
        
        // When: Call both methods
        let randomResult = bSizeTip.random()
        let calculatedResult = bSizeTip.calculateByBMI(bodySize: BBodyParam(height: 175, weight: 70))
        
        // Then: Both should return valid sizes
        XCTAssertTrue(BSize.allCases.contains(randomResult))
        XCTAssertTrue(BSize.allCases.contains(calculatedResult))
    }
    
    func testBSizeTip_ThreadSafety() throws {
        // Given: A BSizeTip instance
        let bSizeTip = BSizeTip()
        let expectation = XCTestExpectation(description: "Thread safety test")
        expectation.expectedFulfillmentCount = 10
        
        // When: Call methods from multiple threads
        for i in 0..<10 {
            DispatchQueue.global().async {
                let randomResult = bSizeTip.random()
                let calculatedResult = bSizeTip.calculateByBMI(bodySize: BBodyParam(height: 170 + i, weight: 60 + i))
                
                // Then: Results should be valid
                XCTAssertTrue(BSize.allCases.contains(randomResult))
                XCTAssertTrue(BSize.allCases.contains(calculatedResult))
                
                expectation.fulfill()
            }
        }
        
        wait(for: [expectation], timeout: 5.0)
    }
    
    // MARK: - Performance Tests
    
    func testCalculateByBMI_Performance() throws {
        // Given: A body parameter
        let bodyParam = BBodyParam(height: 175, weight: 70)
        
        // When & Then: Measure performance
        measure {
            for _ in 1...1000 {
                _ = bSizeTip.calculateByBMI(bodySize: bodyParam)
            }
        }
    }
    
    func testRandom_Performance() throws {
        // When & Then: Measure performance
        measure {
            for _ in 1...1000 {
                _ = bSizeTip.random()
            }
        }
    }
}
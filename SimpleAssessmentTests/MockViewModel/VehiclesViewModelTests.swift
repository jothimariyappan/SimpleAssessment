//
//  VehiclesViewModelTests.swift
//  SimpleAssessment
//
//  Created by Jo on 12/7/26.
//


import XCTest
import Combine
@testable import SimpleAssessment
import Alamofire


enum VehicleTestDataFactory {

    static func makeVehicle(
        id: Int,
        name: String? = nil
    ) -> Vehicle {
        Vehicle(
            id: id,
            name: name ?? "Vehicle \(id)",
            model: "Model \(id)",
            battery: 85,
            rangeValue: 120,
            speed: 45,
            odometer: 1200,
            status: "Online",
            imageURL: nil,
            lastUpdated: "2026-12-07T10:30:00Z"
        )
    }

    static func makeVehicles(count: Int) -> [Vehicle] {
        (1...count).map {
            makeVehicle(id: $0)
        }
    }

    static func makeVehicleResponse(
        count: Int = 10,
        page: Int = 1,
        hasNext: Bool = true
    ) -> VehicleBaseModel {

        VehicleBaseModel(
            pageNumber: page,
            pageSize: count,
            totalRecords: 50,
            totalPages: 5,
            hasNext: hasNext,
            vehicles: makeVehicles(count: count).map {
                makeVehicle(id: ($0.id ?? 0) + ((page - 1) * count))
            }
        )
    }
}


final class VehiclesViewModelTests: XCTestCase {

    private var sut: VehiclesViewModel!
    private var mockInteractor: MockVehicleInteractor!
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()

        mockInteractor = MockVehicleInteractor()
        sut = VehiclesViewModel(interactor: mockInteractor)
        cancellables = []
    }

    override func tearDown() {
        cancellables.removeAll()
        sut = nil
        mockInteractor = nil

        super.tearDown()
    }

    // MARK: - Initial State

    func testInitialState() {

        guard case .idle = sut.vehicles else {
            return XCTFail("Expected vehicles state to be idle")
        }

        guard case .idle = sut.vehicleDetail else {
            return XCTFail("Expected vehicle detail state to be idle")
        }

        XCTAssertTrue(sut.hasMore)
        XCTAssertFalse(sut.isLoadingNextPage)
    }

    // MARK: - Vehicle List

    func testLoadVehicles_Success() {

        let expectation = expectation(
            description: "Vehicles loaded"
        )

        let expectedVehicles = VehicleTestDataFactory.makeVehicles(count: 10)

        mockInteractor.vehiclesResult = .success(
            VehicleBaseModel(
                pageNumber: 1,
                pageSize: 10,
                totalRecords: 50,
                totalPages: 5,
                hasNext: true,
                vehicles: expectedVehicles
            )
        )

        sut.$vehicles
            .dropFirst()
            .sink { state in

                if case .loaded(let vehicles) = state {

                    XCTAssertEqual(vehicles.count, 10)
                    XCTAssertEqual(vehicles.first?.id, 1)
                    XCTAssertEqual(vehicles.last?.id, 10)

                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        sut.loadVehicles()

        wait(for: [expectation], timeout: 3)

        XCTAssertEqual(mockInteractor.getVehiclesCallCount, 1)
        XCTAssertEqual(mockInteractor.requestedPages, [1])
        XCTAssertTrue(sut.hasMore)
    }

    func testLoadVehicles_EmptyResponse() {

        let expectation = expectation(
            description: "Empty vehicle response"
        )

        mockInteractor.vehiclesResult = .success(
            VehicleBaseModel(
                pageNumber: 1,
                pageSize: 10,
                totalRecords: 0,
                totalPages: 0,
                hasNext: false,
                vehicles: []
            )
        )

        sut.$vehicles
            .dropFirst()
            .sink { state in

                if case .loaded(let vehicles) = state {
                    XCTAssertTrue(vehicles.isEmpty)
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        sut.loadVehicles()

        wait(for: [expectation], timeout: 3)

        XCTAssertFalse(sut.hasMore)
    }

    func testLoadVehicles_Failure() {

        let expectation = expectation(
            description: "Vehicle API failed"
        )

        mockInteractor.vehiclesResult = .failure(
            .sessionTaskFailed(
                error: URLError(.notConnectedToInternet)
            )
        )

        sut.$vehicles
            .dropFirst()
            .sink { state in

                if case .failed(let message) = state {
                    XCTAssertFalse(message.isEmpty)
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        sut.loadVehicles()

        wait(for: [expectation], timeout: 3)
    }

    func testLoadVehicles_InteractorNil() {

        let viewModel = VehiclesViewModel(interactor: nil)

        viewModel.loadVehicles()

        guard case .failed(let message) = viewModel.vehicles else {
            return XCTFail("Expected failed state")
        }

        XCTAssertEqual(message, "No interactor")
    }

    func testLoadVehicles_VerifyRequestedPage() {

        let expectation = expectation(
            description: "First page requested"
        )

        mockInteractor.vehiclesResult = .success(
            VehicleTestDataFactory.makeVehicleResponse(page: 1)
        )

        sut.$vehicles
            .dropFirst()
            .sink { state in
                if case .loaded = state {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        sut.loadVehicles()

        wait(for: [expectation], timeout: 3)

        XCTAssertEqual(mockInteractor.requestedPages, [1])
    }

    // MARK: - Pagination

    func testLoadMore_ThresholdReached() {

        // MARK: First page

        let firstPageExpectation = expectation(
            description: "First page loaded"
        )

        mockInteractor.vehiclesResult = .success(
            VehicleTestDataFactory.makeVehicleResponse(
                count: 10,
                page: 1,
                hasNext: true
            )
        )

        sut.$vehicles
            .first(where: { state in
                if case .loaded(let vehicles) = state {
                    return vehicles.count == 10
                }
                return false
            })
            .sink { _ in
                firstPageExpectation.fulfill()
            }
            .store(in: &cancellables)

        sut.loadVehicles()

        wait(for: [firstPageExpectation], timeout: 3)

        XCTAssertEqual(mockInteractor.getVehiclesCallCount, 1)

        // MARK: Second page

        let secondPageExpectation = expectation(
            description: "Second page loaded"
        )

        mockInteractor.vehiclesResult = .success(
            VehicleTestDataFactory.makeVehicleResponse(
                count: 10,
                page: 2,
                hasNext: true
            )
        )

        sut.$vehicles
            .first(where: { state in
                if case .loaded(let vehicles) = state {
                    return vehicles.count == 20
                }
                return false
            })
            .sink { _ in
                secondPageExpectation.fulfill()
            }
            .store(in: &cancellables)

        // Offset 2 triggers at Vehicle 8 with your current helper.
        let thresholdVehicle = VehicleTestDataFactory.makeVehicle(id: 8)

        sut.loadMore(model: thresholdVehicle)

        wait(for: [secondPageExpectation], timeout: 3)

        // MARK: Assertions

        XCTAssertEqual(mockInteractor.getVehiclesCallCount, 2)
        XCTAssertEqual(mockInteractor.requestedPages, [1, 2])

        guard case .loaded(let vehicles) = sut.vehicles else {
            return XCTFail("Expected loaded vehicles")
        }

        XCTAssertEqual(vehicles.count, 20)
        XCTAssertEqual(vehicles.first?.id, 1)
        XCTAssertEqual(vehicles.last?.id, 20)
    }


    func testLoadMore_ThresholdNotReached() {

        let expectation = expectation(
            description: "First page loaded"
        )

        mockInteractor.vehiclesResult = .success(
            VehicleTestDataFactory.makeVehicleResponse()
        )

        sut.$vehicles
            .dropFirst()
            .sink { state in
                if case .loaded = state {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        sut.loadVehicles()

        wait(for: [expectation], timeout: 3)

        sut.loadMore(
            model: VehicleTestDataFactory.makeVehicle(id: 1)
        )

        XCTAssertEqual(mockInteractor.getVehiclesCallCount, 1)
    }

    func testLoadMore_NoMorePages() {

        let expectation = expectation(
            description: "First page loaded"
        )

        mockInteractor.vehiclesResult = .success(
            VehicleTestDataFactory.makeVehicleResponse(
                hasNext: false
            )
        )

        sut.$vehicles
            .dropFirst()
            .sink { state in
                if case .loaded = state {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        sut.loadVehicles()

        wait(for: [expectation], timeout: 3)

        sut.loadMore(
            model: VehicleTestDataFactory.makeVehicle(id: 9)
        )

        XCTAssertFalse(sut.hasMore)
        XCTAssertEqual(mockInteractor.getVehiclesCallCount, 1)
    }

    // MARK: - Vehicle Details

    func testFetchVehicleDetails_Success() {

        let expectation = expectation(
            description: "Vehicle details loaded"
        )

        let expectedVehicle = VehicleTestDataFactory.makeVehicle(id: 101)

        mockInteractor.vehicleDetailResult = .success(expectedVehicle)

        sut.$vehicleDetail
            .dropFirst()
            .sink { state in

                if case .loaded(let vehicle) = state {
                    XCTAssertEqual(vehicle.id, 101)
                    XCTAssertEqual(vehicle.name, "Vehicle 101")
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        sut.fetchvehicleDetails(vehicleId: 101)

        wait(for: [expectation], timeout: 3)

        XCTAssertEqual(
            mockInteractor.requestedVehicleIDs,
            [101]
        )
    }

    func testFetchVehicleDetails_Failure() {

        let expectation = expectation(
            description: "Vehicle details failed"
        )

        mockInteractor.vehicleDetailResult = .failure(
            .sessionTaskFailed(
                error: URLError(.notConnectedToInternet)
            )
        )

        sut.$vehicleDetail
            .dropFirst()
            .sink { state in

                if case .failed(let message) = state {
                    XCTAssertFalse(message.isEmpty)
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        sut.fetchvehicleDetails(vehicleId: 101)

        wait(for: [expectation], timeout: 3)
    }

    func testFetchVehicleDetails_InteractorNil() {

        let viewModel = VehiclesViewModel(interactor: nil)

        viewModel.fetchvehicleDetails(vehicleId: 101)

        guard case .failed(let message) = viewModel.vehicleDetail else {
            return XCTFail("Expected failed state")
        }

        XCTAssertFalse(message.isEmpty)
    }
}

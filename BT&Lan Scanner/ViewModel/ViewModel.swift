//
//  ViewModel.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 03.02.2026.
//

import Combine
import Foundation
import CoreData

class ViewModel: ObservableObject {
    private var moc = DataController.shared.container.viewContext
    
    private var btService = BTService()
    private var lanService = LANService()
    
    @Published var btDevices: [BTPeripheralModel] = []
    @Published var btScanning: Bool = false
    
    @Published var lanDevices: [LANDeviceModel] = []
    @Published var lanScanning: Bool = false
    
    private var cancellableSet: Set<AnyCancellable> = []
    private var timer: Timer?
    
    var alertTitle = ""
    @Published var isAlertPresented = false
    var alertMessage = ""
    
    init() {
        btService.errorHandler = showAlert
        
        btService.$discoveredPeripherals
            .assign(to: \.btDevices, on: self)
            .store(in: &cancellableSet)
        btService.$isScanning
            .assign(to: \.btScanning, on: self)
            .store(in: &cancellableSet)
        
        lanService.$discoveredDevices
            .assign(to: \.lanDevices, on: self)
            .store(in: &cancellableSet)
        lanService.$isScanning
            .assign(to: \.lanScanning, on: self)
            .store(in: &cancellableSet)
    }
    
    func startScan() {
        guard btService.isAvailable || lanService.isAvailable else {
            showAlert(message: "Scanning currently unavailable. Please, check your Bluetooth and Network settings.")
            return
        }
        
        btService.startScan()
        lanService.startScan()
        timer = Timer.scheduledTimer(withTimeInterval: 15.0, repeats: false) { [weak self] _ in
            self?.stopScan()
        }
    }
    
    func stopScan() {
        timer?.invalidate()
        btService.stopScan()
        lanService.stopScan()
        
        saveSeance()
        
        showAlert(title: "Success", message: "\(btDevices.count) Bluetooth and \(lanDevices.count) LAN devices was found during scanning. This seance is saved in history.")
    }
    
    func saveSeance() {
        let seance = SeanceEntity(context: moc)
        seance.date = .now
        seance.btPeripherals = Set(btDevices.map { $0.toEntity(with: moc) }) as NSSet
        seance.lanDevices = Set(lanDevices.map { $0.toEntity(with: moc) }) as NSSet
        do {
            try moc.save()
        } catch {
            print(error.localizedDescription)
        }
    }
    
    func showAlert(title: String = "Warning", message: String = "An unknown error occured") {
        alertTitle = title
        alertMessage = message
        isAlertPresented = true
    }
}

//
//  ContentView.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 03.02.2026.
//

import SwiftUI

struct ContentView: View {
    enum Mode {
        case scan
        case history
    }
    
    @Environment(\.managedObjectContext) var moc
    @FetchRequest(
        sortDescriptors: [SortDescriptor(\.date)]
    ) var seances: FetchedResults<SeanceEntity>
    @StateObject private var vm = ViewModel()
    
    @State private var mode: Mode = .scan
    
    var body: some View {
        NavigationView {
            Group {
                switch mode {
                case .scan:
                    if vm.btDevices.isEmpty && vm.lanDevices.isEmpty {
                        if vm.btScanning == false && vm.lanScanning == false {
                            Text("Click \"Start\" button to search devices")
                        } else {
                            ProgressView {
                                Text("Searching...")
                            }
                        }
                    } else {
                        ScanResultListView(
                            btScanning: $vm.btScanning,
                            lanScanning: $vm.lanScanning,
                            btDevices: vm.btDevices,
                            lanDevices: vm.lanDevices
                        )
                    }
                case .history:
                    if seances.isEmpty {
                        Text("You haven't scanned anything yet")
                    } else {
                        List {
                            Section {
                                ForEach(seances) { seance in
                                    NavigationLink {
                                        ScanResultListView(
                                            btDevices: seance.btPeripherals?.allObjects.compactMap { ($0 as? BTPeripheralEntity)?.toModel() } ?? [],
                                            lanDevices: seance.lanDevices?.allObjects.compactMap { ($0 as? LANDeviceEntity)?.toModel() } ?? []
                                        )
                                    } label: {
                                        if let date = seance.date {
                                            Text(date.formatted(date: .long, time: .shortened))
                                        }
                                    }
                                }
                            } header: {
                                Text("Seances")
                            }
                        }
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    if mode == .scan {
                        if vm.btScanning || vm.lanScanning {
                            Button("Stop", action: vm.stopScan)
                        } else {
                            Button("Scan", action: vm.startScan)
                        }
                    }
                }
                
                ToolbarItem(placement: .title) {
                    Picker("", selection: $mode) {
                        Text("Scan").tag(Mode.scan)
                        Text("History").tag(Mode.history)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
            }
            .alert(vm.alertTitle, isPresented: $vm.isAlertPresented) {
                Button("OK") {
                    vm.isAlertPresented = false
                }
            } message: {
                Text(vm.alertMessage)
            }
        }
    }
}

#Preview {
    ContentView()
}

//
//  AppFeature.swift
//  StikDebug
//

import SwiftUI

enum AppFeature: String, CaseIterable, Identifiable {
    case home
    case scripts
    case tools
    case devices
    case console
    case deviceInfo = "deviceinfo"
    case profiles
    case processes
    case launchApps = "launchapps"
    case location
    case battery
    case advancedTools = "advanced-tools"
    case settings

    var id: String {
        rawValue
    }

    var title: LocalizedStringKey {
        switch self {
        case .home:
            return "JIT"
        case .scripts:
            return "Scripts"
        case .tools:
            return "Tools"
        case .devices:
            return "Devices"
        case .console:
            return "Console"
        case .deviceInfo:
            return "Device Info"
        case .profiles:
            return "App Expiry"
        case .launchApps:
            return "Launch Apps"
        case .processes:
            return "Processes"
        case .location:
            return "Location"
        case .battery:
            return "Battery Health"
        case .advancedTools:
            return "Advanced Tools"
        case .settings:
            return "Settings"
        }
    }

    var detail: LocalizedStringKey {
        switch self {
        case .home:
            return "Enable JIT for installed apps"
        case .scripts:
            return "Manage and run JS scripts"
        case .tools:
            return "Access additional tools"
        case .devices:
            return "Pair, view, and control nearby devices"
        case .console:
            return "Live device logs"
        case .deviceInfo:
            return "View detailed device metadata"
        case .profiles:
            return "Check app expiration dates"
        case .launchApps:
            return "Launch installed apps without enabling JIT"
        case .processes:
            return "Inspect running apps"
        case .location:
            return "Simulate GPS location"
        case .battery:
            return "Battery history, cycles, temperature, and insights"
        case .advancedTools:
            return "Files, captures, crash reports, and device controls"
        case .settings:
            return "Configure StikDebug"
        }
    }

    var toolTitle: LocalizedStringKey {
        switch self {
        case .location:
            return "Location Simulation"
        case .battery:
            return "Battery Health"
        case .advancedTools:
            return "Advanced Tools"
        default:
            return title
        }
    }

    var systemImage: String {
        switch self {
        case .home:
            return "bolt.fill"
        case .scripts:
            return "scroll"
        case .tools:
            return "wrench.and.screwdriver"
        case .devices:
            return "ipad.and.iphone"
        case .console:
            return "terminal"
        case .deviceInfo:
            return DevicePresentation.localSystemImage
        case .profiles:
            return "calendar.badge.clock"
        case .launchApps:
            return "square.grid.2x2"
        case .processes:
            return "rectangle.stack.person.crop"
        case .location:
            return "location"
        case .battery:
            return "battery.100percent"
        case .advancedTools:
            return "wrench.and.screwdriver"
        case .settings:
            return "gearshape.fill"
        }
    }

    @ViewBuilder
    var destination: some View {
        switch self {
        case .home:
            HomeView()
        case .scripts:
            ScriptListView()
        case .tools:
            ToolsView()
        case .devices:
            NavigationStack { NearbyDeviceControlView() }
        case .console:
            ConsoleLogsView()
        case .deviceInfo:
            DeviceInfoView()
        case .profiles:
            ProfileView()
        case .launchApps:
            InstalledAppsListView(onSelectApp: { _, _ in }, showDoneButton: false, mode: .launch)
        case .processes:
            ProcessInspectorView()
        case .location:
            LocationSimulationView()
        case .battery:
            BatteryHealthView()
        case .advancedTools:
            AdvancedToolsView()
        case .settings:
            SettingsView()
        }
    }
}

extension AppFeature {
    static let mainTabs: [AppFeature] = [.home, .tools, .devices, .settings]
    static let toolList: [AppFeature] = [.launchApps, .scripts, .console, .deviceInfo, .profiles, .processes, .location, .battery, .advancedTools]
}

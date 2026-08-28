import Foundation

/**
 Defines the data models used to represent sections and items in the Settings collection view.
 */

// MARK: - Settings Section

struct SettingsSection: Hashable {

    let id = UUID()
    let title: String

    static let account = SettingsSection(title: "Account")
    static let connectivity = SettingsSection(title: "Connectivity")
    static let preferences = SettingsSection(title: "Preferences")
}

// MARK: - Settings Item

struct SettingsItem: Hashable {

    let id = UUID()
    let title: String
    let iconName: String
}

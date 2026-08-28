import Foundation

/**
 Manages the sections and items displayed in the Settings collection view.
 This class handles adding and deleting sections and items
 */

class SettingsDataManager {
    
    // MARK: - Sections
    
    var sections: [SettingsSection] = [
        .account,
        .connectivity,
        .preferences
    ]
    
    // MARK: - Items
    
    var items: [SettingsSection: [SettingsItem]] = [
        .account: [
            SettingsItem(title: "Profile", iconName: "person.circle")
        ],
        .connectivity: [
            SettingsItem(title: "Wi-Fi", iconName: "wifi"),
            SettingsItem(title: "Bluetooth", iconName: "dot.radiowaves.left.and.right"),
            SettingsItem(title: "Airplane Mode", iconName: "airplane")
        ],
        .preferences: [
            SettingsItem(title: "Notifications", iconName: "bell"),
            SettingsItem(title: "Sounds", iconName: "speaker.wave.2"),
            SettingsItem(title: "Focus", iconName: "moon")
        ]
    ]
    
    // MARK: - Add Item
    
    func addItem(
        title: String,
        iconName: String = "gear",
        to section: SettingsSection
    ) {
        let item = SettingsItem(
            title: title,
            iconName: iconName
        )
        items[section, default: []].append(item)
    }
    
    // MARK: - Delete Item
    
    func deleteItem(
        _ item: SettingsItem,
        from section: SettingsSection
    ) {
        items[section]?.removeAll {
            $0 == item
        }
    }
    
    // MARK: - Add Section
    
    func addSection(_ section: SettingsSection) {
        sections.append(section)
        items[section] = []
    }
    
    // MARK: - Delete Section
    
    func deleteSection(_ section: SettingsSection) {
        sections.removeAll {
            $0 == section
        }
        items.removeValue(forKey: section)
    }
}

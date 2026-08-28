import UIKit

/**
 Handles all UIAlertController actions for adding and deleting
 sections and items in the Settings collection view.
 */

extension ViewController {

    // MARK: - Add Item Alert

    func showAddItemAlert(for section: SettingsSection) {
        let alert = UIAlertController(title: "Add Item", message: "Enter item name", preferredStyle: .alert)
        alert.addTextField { textField in
            textField.placeholder = "Item name"
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Add", style: .default) { _ in
            guard let name = alert.textFields?.first?.text, !name.isEmpty else {
                return
            }
            self.dataManager.addItem(title: name, to: section)
            self.expandedSections.insert(section)
            self.applySnapshot()
        })
        present(alert, animated: true)
    }

    // MARK: - Add Section Alert

    func showAddSectionAlert() {
        let alert = UIAlertController(title: "Add Section", message: "Enter section name", preferredStyle: .alert)
        alert.addTextField { textField in
            textField.placeholder = "Section name"
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Add", style: .default) { _ in
            guard let name = alert.textFields?.first?.text, !name.isEmpty else {
                return
            }
            let newSection = SettingsSection(title: name)
            self.dataManager.addSection(newSection)
            self.expandedSections.insert(newSection)
            self.applySnapshot()
        })
        present(alert, animated: true)
    }

    // MARK: - Delete Item Alert
    
    func showDeleteItemAlert(_ item: SettingsItem, from section: SettingsSection) {
        let alert = UIAlertController(title: item.title, message: "Do you want to delete this item?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { _ in
            self.dataManager.deleteItem(item, from: section)
            self.applySnapshot()
        })
        present(alert, animated: true)
    }

    // MARK: - Delete Section Alert

    func showDeleteSectionAlert(_ section: SettingsSection) {
        let alert = UIAlertController(title: "Delete Section", message: "Do you want to delete \(section.title)?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { _ in
            self.expandedSections.remove(section)
            self.dataManager.deleteSection(section)
            self.applySnapshot()
        })
        present(alert, animated: true)
    }
}

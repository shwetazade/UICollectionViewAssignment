import UIKit

/**
 Manages the Settings collection view, including displaying sections and items,
 expand/collapse functionality, search, and Diffable Data Source updates.
 */

class ViewController: UIViewController, UICollectionViewDelegate, UISearchBarDelegate {
    
    // MARK: - Collection View
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 1
        layout.minimumInteritemSpacing = 0
        layout.itemSize = CGSize(width: UIScreen.main.bounds.width - 32, height: 50)
        layout.headerReferenceSize = CGSize(width: 0, height: 40)
        return UICollectionView(frame: .zero, collectionViewLayout: layout)
    }()
    
    // MARK: - Data Source
    
    private var dataSource: UICollectionViewDiffableDataSource<SettingsSection, SettingsItem>?
    let dataManager = SettingsDataManager()
    var expandedSections: Set<SettingsSection> = []
    
    // MARK: - Search
    
    private let searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.placeholder = "Search Settings"
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        return searchBar
    }()
    
    private var searchText = ""
    
    // MARK: - View Life Cycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Settings"
        view.backgroundColor = .systemGroupedBackground
        expandedSections = Set(dataManager.sections)
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addItemTapped))
        
        view.addSubview(searchBar)
        view.addSubview(collectionView)
        
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.delegate = self
        searchBar.delegate = self
        
        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.topAnchor.constraint(equalTo: searchBar.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        collectionView.register(SettingsCollectionViewCell.self, forCellWithReuseIdentifier: SettingsCollectionViewCell.identifier)
        collectionView.register(
            SettingsSectionHeaderView.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
            withReuseIdentifier: SettingsSectionHeaderView.identifier
        )
        
        configureDataSource()
        applySnapshot()
    }
    
    // MARK: - Diffable Data Source
    
    private func configureDataSource() {
        
        dataSource = UICollectionViewDiffableDataSource<SettingsSection, SettingsItem>(
            collectionView: collectionView
        ) { collectionView, indexPath, item in
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: SettingsCollectionViewCell.identifier,
                for: indexPath
            ) as? SettingsCollectionViewCell
            cell?.configure(with: item)
            return cell
        }
        
        dataSource?.supplementaryViewProvider = { collectionView, kind, indexPath in
            let header = collectionView.dequeueReusableSupplementaryView(
                ofKind: kind,
                withReuseIdentifier: SettingsSectionHeaderView.identifier,
                for: indexPath
            ) as? SettingsSectionHeaderView
            guard let section = self.dataSource?.snapshot().sectionIdentifiers[indexPath.section] else {
                return header
            }
            header?.titleLabel.text = section.title
            
            // MARK: - Expand / Collapse
            
            header?.onTap = {
                if self.expandedSections.contains(section) {
                    self.expandedSections.remove(section)
                    header?.setExpanded(false)
                } else {
                    self.expandedSections.insert(section)
                    header?.setExpanded(true)
                }
                self.applySnapshot()
            }
            
            // MARK: - Delete Section
            
            header?.onDelete = {
                self.showDeleteSectionAlert(section)
            }
            
            return header
        }
    }
    
    // MARK: - Snapshot
    
    func applySnapshot() {
        var snapshot = NSDiffableDataSourceSnapshot<SettingsSection, SettingsItem>()
        for section in dataManager.sections {
            let items = dataManager.items[section] ?? []
            let filteredItems = items.filter {
                searchText.isEmpty || $0.title.localizedCaseInsensitiveContains(searchText)
            }
            snapshot.appendSections([section])
            if expandedSections.contains(section) {
                snapshot.appendItems(filteredItems, toSection: section)
            }
        }
        
        dataSource?.apply(snapshot, animatingDifferences: true)
    }
    
    // MARK: - Add Item
    
    @objc private func addItemTapped() {
        let alert = UIAlertController(title: "Add Item", message: "Choose a section", preferredStyle: .actionSheet)
        for section in dataManager.sections {
            alert.addAction(UIAlertAction(title: section.title, style: .default) { _ in
                self.showAddItemAlert(for: section)
            })
        }
        alert.addAction(UIAlertAction(title: "Add New Section", style: .default) { _ in
            self.showAddSectionAlert()
        })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }
}

// MARK: - UICollectionViewDelegate

extension ViewController {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let item = dataSource?.itemIdentifier(for: indexPath),
              let section = dataSource?.snapshot().sectionIdentifiers[indexPath.section] else {
            return
        }
        showDeleteItemAlert(item, from: section)
    }
}

// MARK: - UISearchBarDelegate

extension ViewController {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        self.searchText = searchText
        applySnapshot()
    }
}

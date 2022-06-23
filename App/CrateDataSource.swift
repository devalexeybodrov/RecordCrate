import UIKit

final class CrateDataSource: UITableViewDiffableDataSource<Shelf, Int> {
    override func tableView(_: UITableView, titleForHeaderInSection section: Int) -> String? {
        let sections = snapshot().sectionIdentifiers
        guard sections.indices.contains(section) else { return nil }
        return sections[section].rawValue
    }

    func show(_ groups: [Shelf: [Int]], animated: Bool) {
        var snapshot = NSDiffableDataSourceSnapshot<Shelf, Int>()
        for shelf in Shelf.allCases {
            guard let ids = groups[shelf], !ids.isEmpty else { continue }
            snapshot.appendSections([shelf])
            snapshot.appendItems(ids, toSection: shelf)
        }
        apply(snapshot, animatingDifferences: animated)
    }
}

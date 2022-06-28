import UIKit

final class CrateController: UITableViewController {
    // MARK: - Properties

    private var crate = Crate(albums: Album.crate)
    private var source: CrateDataSource?
    private var query = ""

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Record Crate"
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 76
        tableView.separatorInset.left = 84
        navigationController?.navigationBar.prefersLargeTitles = true
        source = CrateDataSource(tableView: tableView) { [weak self] table, _, id in
            guard let self = self, let album = self.crate.albums.first(where: { $0.id == id }) else { return nil }
            let cell = table.dequeueReusableCell(withIdentifier: "Album")
                ?? UITableViewCell(style: .subtitle, reuseIdentifier: "Album")
            var content = cell.defaultContentConfiguration()
            content.image = Sleeve.image(for: album.id)
            content.textProperties.font = .preferredFont(forTextStyle: .headline)
            content.secondaryTextProperties.color = .secondaryLabel
            content.text = album.title
            content.secondaryText = album.artist
            content.directionalLayoutMargins.top = 10
            content.directionalLayoutMargins.bottom = 10
            cell.contentConfiguration = content
            cell.accessibilityHint = "Double tap to move this record to the other shelf."
            return cell
        }
        let search = UISearchController(searchResultsController: nil)
        search.obscuresBackgroundDuringPresentation = false
        search.searchResultsUpdater = self
        search.searchBar.placeholder = "Title or artist"
        navigationItem.searchController = search
        navigationItem.hidesSearchBarWhenScrolling = false
        refresh(animated: false)
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        guard let id = source?.itemIdentifier(for: indexPath) else { return }
        crate.toggle(id)
        refresh(animated: true)
    }

    // MARK: - Updates

    private func refresh(animated: Bool) {
        let groups = crate.shelves(for: query)
        let message = UILabel()
        message.text = "No matches. Try another artist."
        message.textAlignment = .center
        message.textColor = .secondaryLabel
        message.numberOfLines = 0
        tableView.backgroundView = groups.isEmpty ? message : nil
        source?.show(groups, animated: animated)
    }
}

extension CrateController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        query = searchController.searchBar.text ?? ""
        refresh(animated: false)
    }
}

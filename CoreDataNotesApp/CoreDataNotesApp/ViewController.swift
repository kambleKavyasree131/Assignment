import UIKit
import CoreData

class ViewController: UIViewController {

    var notes: [ Note ] = []
    let context = (UIApplication.shared.delegate
        as! AppDelegate)
        .persistentContainer.viewContext
    let tableView = UITableView()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white

        title = "My Notes"

        setupTableView()
        setupNavigationBar()

        fetchNotes()
    }

    // navigation bar

    func setupNavigationBar() {

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addNoteTapped)
        )
    }

    // table view

    func setupTableView() {

        tableView.frame = view.bounds

        tableView.autoresizingMask = [
            .flexibleWidth,
            .flexibleHeight
        ]

        tableView.delegate = self
        tableView.dataSource = self

        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "NoteCell"
        )

        view.addSubview(tableView)
    }

    // func to fetch notes

    func fetchNotes() {

        let request: NSFetchRequest<Note> = Note.fetchRequest()

        request.sortDescriptors = [
            NSSortDescriptor(
                key: "createdAt",
                ascending: false
            )
        ]

        do {

            notes = try context.fetch(request)

            tableView.reloadData()

        } catch {

            print("Fetch error:", error.localizedDescription)
        }
    }

    // add note

    @objc func addNoteTapped() {

        showNoteAlert()
    }

    // function to save note

    func saveNote(title: String, content: String) {

        let note = Note(context: context)

        note.title = title
        note.content = content
        note.createdAt = Date()

        do {

            try context.save()

            fetchNotes()

        } catch {

            print("Save error:", error.localizedDescription)
        }
    }

    // function to update the notes

    func updateNote(
        note: Note,
        title: String,
        content: String
    ) {

        note.title = title
        note.content = content

        do {

            try context.save()

            fetchNotes()

        } catch {

            print("Update error:", error.localizedDescription)
        }
    }

    // function to delete the notes

    func deleteNote(at indexPath: IndexPath) {

        let note = notes[indexPath.row]

        context.delete(note)

        do {

            try context.save()

            fetchNotes()

        } catch {

            print("Delete error:", error.localizedDescription)
        }
    }
}

extension ViewController:
    UITableViewDataSource,
    UITableViewDelegate {

    // Number of rows

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {

        return notes.count
    }

    // Cell configuration

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "NoteCell",
            for: indexPath
        )

        let note = notes[indexPath.row]

        var content = cell.defaultContentConfiguration()

        content.text = note.title
        content.secondaryText = note.content

        content.secondaryTextProperties.numberOfLines = 2

        cell.contentConfiguration = content

        cell.accessoryType = .disclosureIndicator

        return cell
    }

    // Select note to edit

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {

        let note = notes[indexPath.row]

        showNoteAlert(note: note)

        tableView.deselectRow(
            at: indexPath,
            animated: true
        )
    }

    // Swipe to delete

    func tableView(
        _ tableView: UITableView,
        commit editingStyle: UITableViewCell.EditingStyle,
        forRowAt indexPath: IndexPath
    ) {

        if editingStyle == .delete {

            deleteNote(at: indexPath)
        }
    }
}

extension ViewController {

    func showNoteAlert(note: Note? = nil) {

        let isEditing = note != nil

        let alert = UIAlertController(
            title: isEditing ? "Edit Note" : "Add Note",
            message: nil,
            preferredStyle: .alert
        )

        alert.addTextField { textField in

            textField.placeholder = "Enter title"

            textField.text = note?.title
        }

        alert.addTextField { textField in

            textField.placeholder = "Enter content"

            textField.text = note?.content
        }

        let saveAction = UIAlertAction(
            title: "Save",
            style: .default
        ) { [weak self] _ in

            guard let self = self else { return }

            let title = alert.textFields?[0].text ?? ""

            let content = alert.textFields?[1].text ?? ""

            guard !title.trimmingCharacters(
                in: .whitespacesAndNewlines
            ).isEmpty else {
                return
            }

            if let existingNote = note {

                self.updateNote(
                    note: existingNote,
                    title: title,
                    content: content
                )

            } else {

                self.saveNote(
                    title: title,
                    content: content
                )
            }
        }

        let cancelAction = UIAlertAction(
            title: "Cancel",
            style: .cancel
        )

        alert.addAction(saveAction)
        alert.addAction(cancelAction)

        present(alert, animated: true)
    }
}

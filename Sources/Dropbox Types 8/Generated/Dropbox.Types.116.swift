public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesCreateFolderBatchResultEntry: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.FilesCreateFolderBatchResultEntrySuccess)
        indirect case failure(Dropbox.FilesCreateFolderBatchResultEntryFailure)
        case other(JSON)
    }
}

extension Dropbox.FilesCreateFolderBatchResultEntry {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.FilesCreateFolderBatchResultEntrySuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failure") { return .failure(try Dropbox.FilesCreateFolderBatchResultEntryFailure.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.FilesCreateFolderBatchResultEntrySuccess.coder.json(value)
                case .failure(let value): try Dropbox.FilesCreateFolderBatchResultEntryFailure.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

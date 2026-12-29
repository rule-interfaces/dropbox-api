public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON

extension Dropbox {
    public enum FilesDeleteBatchResultEntry: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.FilesDeleteBatchResultEntrySuccess)
        indirect case failure(Dropbox.FilesDeleteBatchResultEntryFailure)
        case other(JSON)
    }
}

extension Dropbox.FilesDeleteBatchResultEntry {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.FilesDeleteBatchResultEntrySuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failure") { return .failure(try Dropbox.FilesDeleteBatchResultEntryFailure.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.FilesDeleteBatchResultEntrySuccess.coder.json(value)
                case .failure(let value): try Dropbox.FilesDeleteBatchResultEntryFailure.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON

extension Dropbox {
    public enum FilesRelocationBatchResultEntry: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.FilesRelocationBatchResultEntrySuccess)
        indirect case failure(Dropbox.FilesRelocationBatchResultEntryFailure)
        case other(JSON)
    }
}

extension Dropbox.FilesRelocationBatchResultEntry {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.FilesRelocationBatchResultEntrySuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failure") { return .failure(try Dropbox.FilesRelocationBatchResultEntryFailure.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.FilesRelocationBatchResultEntrySuccess.coder.json(value)
                case .failure(let value): try Dropbox.FilesRelocationBatchResultEntryFailure.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

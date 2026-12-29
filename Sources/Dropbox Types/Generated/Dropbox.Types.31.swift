public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON

extension Dropbox {
    public enum FilesLockFileResultEntry: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.FilesLockFileResultEntrySuccess)
        indirect case failure(Dropbox.FilesLockFileResultEntryFailure)
        case other(JSON)
    }
}

extension Dropbox.FilesLockFileResultEntry {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.FilesLockFileResultEntrySuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failure") { return .failure(try Dropbox.FilesLockFileResultEntryFailure.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.FilesLockFileResultEntrySuccess.coder.json(value)
                case .failure(let value): try Dropbox.FilesLockFileResultEntryFailure.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

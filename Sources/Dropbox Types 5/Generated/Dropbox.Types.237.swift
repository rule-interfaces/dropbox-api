public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesFileLockContent: Hashable, Sendable, JSON.Coded {
        indirect case unlocked(Dropbox.FilesFileLockContentUnlocked)
        indirect case singleUser(Dropbox.FilesFileLockContentSingleUser)
        case other(JSON)
    }
}

extension Dropbox.FilesFileLockContent {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("single_user") { return .singleUser(try Dropbox.FilesFileLockContentSingleUser.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unlocked") { return .unlocked(try Dropbox.FilesFileLockContentUnlocked.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unlocked(let value): try Dropbox.FilesFileLockContentUnlocked.coder.json(value)
                case .singleUser(let value): try Dropbox.FilesFileLockContentSingleUser.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesMoveIntoVaultError: Hashable, Sendable, JSON.Coded {
        indirect case isSharedFolder(Dropbox.FilesMoveIntoVaultErrorIsSharedFolder)
        case other(JSON)
    }
}

extension Dropbox.FilesMoveIntoVaultError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("is_shared_folder") { return .isSharedFolder(try Dropbox.FilesMoveIntoVaultErrorIsSharedFolder.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .isSharedFolder(let value): try Dropbox.FilesMoveIntoVaultErrorIsSharedFolder.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

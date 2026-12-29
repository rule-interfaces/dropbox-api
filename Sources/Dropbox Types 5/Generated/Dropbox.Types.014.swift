public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingPendingUploadMode: Hashable, Sendable, JSON.Coded {
        indirect case file(Dropbox.SharingPendingUploadModeFile)
        indirect case folder(Dropbox.SharingPendingUploadModeFolder)
        case other(JSON)
    }
}

extension Dropbox.SharingPendingUploadMode {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("file") { return .file(try Dropbox.SharingPendingUploadModeFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder") { return .folder(try Dropbox.SharingPendingUploadModeFolder.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .file(let value): try Dropbox.SharingPendingUploadModeFile.coder.json(value)
                case .folder(let value): try Dropbox.SharingPendingUploadModeFolder.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

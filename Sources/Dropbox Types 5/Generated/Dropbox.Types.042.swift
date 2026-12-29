public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesWriteMode: Hashable, Sendable, JSON.Coded {
        indirect case add(Dropbox.FilesWriteModeAdd)
        indirect case overwrite(Dropbox.FilesWriteModeOverwrite)
        indirect case update(Dropbox.FilesWriteModeUpdate)
        case other(JSON)
    }
}

extension Dropbox.FilesWriteMode {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("add") { return .add(try Dropbox.FilesWriteModeAdd.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("overwrite") { return .overwrite(try Dropbox.FilesWriteModeOverwrite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("update") { return .update(try Dropbox.FilesWriteModeUpdate.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .add(let value): try Dropbox.FilesWriteModeAdd.coder.json(value)
                case .overwrite(let value): try Dropbox.FilesWriteModeOverwrite.coder.json(value)
                case .update(let value): try Dropbox.FilesWriteModeUpdate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesListRevisionsMode: Hashable, Sendable, JSON.Coded {
        indirect case path(Dropbox.FilesListRevisionsModePath)
        indirect case id(Dropbox.FilesListRevisionsModeId)
        case other(JSON)
    }
}

extension Dropbox.FilesListRevisionsMode {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("path") { return .path(try Dropbox.FilesListRevisionsModePath.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("id") { return .id(try Dropbox.FilesListRevisionsModeId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .path(let value): try Dropbox.FilesListRevisionsModePath.coder.json(value)
                case .id(let value): try Dropbox.FilesListRevisionsModeId.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

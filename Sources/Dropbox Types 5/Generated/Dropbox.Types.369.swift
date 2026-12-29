public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesWriteConflictError: Hashable, Sendable, JSON.Coded {
        indirect case file(Dropbox.FilesWriteConflictErrorFile)
        indirect case folder(Dropbox.FilesWriteConflictErrorFolder)
        indirect case fileAncestor(Dropbox.FilesWriteConflictErrorFileAncestor)
        case other(JSON)
    }
}

extension Dropbox.FilesWriteConflictError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("file") { return .file(try Dropbox.FilesWriteConflictErrorFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder") { return .folder(try Dropbox.FilesWriteConflictErrorFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_ancestor") { return .fileAncestor(try Dropbox.FilesWriteConflictErrorFileAncestor.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .file(let value): try Dropbox.FilesWriteConflictErrorFile.coder.json(value)
                case .folder(let value): try Dropbox.FilesWriteConflictErrorFolder.coder.json(value)
                case .fileAncestor(let value): try Dropbox.FilesWriteConflictErrorFileAncestor.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

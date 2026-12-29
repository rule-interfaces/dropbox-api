public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesCreateFolderBatchError: Hashable, Sendable, JSON.Coded {
        indirect case tooManyFiles(Dropbox.FilesCreateFolderBatchErrorTooManyFiles)
        case other(JSON)
    }
}

extension Dropbox.FilesCreateFolderBatchError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("too_many_files") { return .tooManyFiles(try Dropbox.FilesCreateFolderBatchErrorTooManyFiles.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tooManyFiles(let value): try Dropbox.FilesCreateFolderBatchErrorTooManyFiles.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

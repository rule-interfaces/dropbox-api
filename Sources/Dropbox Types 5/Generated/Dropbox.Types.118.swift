public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesDeleteBatchError: Hashable, Sendable, JSON.Coded {
        indirect case tooManyWriteOperations(Dropbox.FilesDeleteBatchErrorTooManyWriteOperations)
        case other(JSON)
    }
}

extension Dropbox.FilesDeleteBatchError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("too_many_write_operations") {
                    return .tooManyWriteOperations(try Dropbox.FilesDeleteBatchErrorTooManyWriteOperations.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tooManyWriteOperations(let value): try Dropbox.FilesDeleteBatchErrorTooManyWriteOperations.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesRelocationBatchErrorEntry: Hashable, Sendable, JSON.Coded {
        indirect case relocationError(Dropbox.FilesRelocationBatchErrorEntryRelocationError)
        indirect case internalError(Dropbox.FilesRelocationBatchErrorEntryInternalError)
        indirect case tooManyWriteOperations(Dropbox.FilesRelocationBatchErrorEntryTooManyWriteOperations)
        case other(JSON)
    }
}

extension Dropbox.FilesRelocationBatchErrorEntry {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("relocation_error") { return .relocationError(try Dropbox.FilesRelocationBatchErrorEntryRelocationError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("internal_error") { return .internalError(try Dropbox.FilesRelocationBatchErrorEntryInternalError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("too_many_write_operations") {
                    return .tooManyWriteOperations(try Dropbox.FilesRelocationBatchErrorEntryTooManyWriteOperations.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .relocationError(let value): try Dropbox.FilesRelocationBatchErrorEntryRelocationError.coder.json(value)
                case .internalError(let value): try Dropbox.FilesRelocationBatchErrorEntryInternalError.coder.json(value)
                case .tooManyWriteOperations(let value): try Dropbox.FilesRelocationBatchErrorEntryTooManyWriteOperations.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

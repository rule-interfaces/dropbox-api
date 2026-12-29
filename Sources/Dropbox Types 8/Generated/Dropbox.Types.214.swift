public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum FilesDeleteError: Hashable, Sendable, JSON.Coded {
        indirect case pathLookup(Dropbox.FilesDeleteErrorPathLookup)
        indirect case pathWrite(Dropbox.FilesDeleteErrorPathWrite)
        indirect case tooManyWriteOperations(Dropbox.FilesDeleteErrorTooManyWriteOperations)
        indirect case tooManyFiles(Dropbox.FilesDeleteErrorTooManyFiles)
        case other(JSON)
    }
}

extension Dropbox.FilesDeleteError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("path_lookup") { return .pathLookup(try Dropbox.FilesDeleteErrorPathLookup.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("path_write") { return .pathWrite(try Dropbox.FilesDeleteErrorPathWrite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("too_many_write_operations") { return .tooManyWriteOperations(try Dropbox.FilesDeleteErrorTooManyWriteOperations.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("too_many_files") { return .tooManyFiles(try Dropbox.FilesDeleteErrorTooManyFiles.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pathLookup(let value): try Dropbox.FilesDeleteErrorPathLookup.coder.json(value)
                case .pathWrite(let value): try Dropbox.FilesDeleteErrorPathWrite.coder.json(value)
                case .tooManyWriteOperations(let value): try Dropbox.FilesDeleteErrorTooManyWriteOperations.coder.json(value)
                case .tooManyFiles(let value): try Dropbox.FilesDeleteErrorTooManyFiles.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesUploadSessionType: Hashable, Sendable, JSON.Coded {
        indirect case sequential(Dropbox.FilesUploadSessionTypeSequential)
        indirect case concurrent(Dropbox.FilesUploadSessionTypeConcurrent)
        case other(JSON)
    }
}

extension Dropbox.FilesUploadSessionType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("sequential") { return .sequential(try Dropbox.FilesUploadSessionTypeSequential.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("concurrent") { return .concurrent(try Dropbox.FilesUploadSessionTypeConcurrent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sequential(let value): try Dropbox.FilesUploadSessionTypeSequential.coder.json(value)
                case .concurrent(let value): try Dropbox.FilesUploadSessionTypeConcurrent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

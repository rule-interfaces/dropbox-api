public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FileRequestsUpdateFileRequestDeadline: Hashable, Sendable, JSON.Coded {
        indirect case noUpdate(Dropbox.FileRequestsUpdateFileRequestDeadlineNoUpdate)
        indirect case update(Dropbox.FileRequestsUpdateFileRequestDeadlineUpdate)
        case other(JSON)
    }
}

extension Dropbox.FileRequestsUpdateFileRequestDeadline {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("no_update") { return .noUpdate(try Dropbox.FileRequestsUpdateFileRequestDeadlineNoUpdate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("update") { return .update(try Dropbox.FileRequestsUpdateFileRequestDeadlineUpdate.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .noUpdate(let value): try Dropbox.FileRequestsUpdateFileRequestDeadlineNoUpdate.coder.json(value)
                case .update(let value): try Dropbox.FileRequestsUpdateFileRequestDeadlineUpdate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

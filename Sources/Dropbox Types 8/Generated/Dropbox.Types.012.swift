public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesSaveUrlResult: Hashable, Sendable, JSON.Coded {
        indirect case asyncJobId(Dropbox.FilesSaveUrlResultAsyncJobId)
        indirect case complete(Dropbox.FilesSaveUrlResultComplete)
        case other(JSON)
    }
}

extension Dropbox.FilesSaveUrlResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.FilesSaveUrlResultComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("async_job_id") { return .asyncJobId(try Dropbox.FilesSaveUrlResultAsyncJobId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .asyncJobId(let value): try Dropbox.FilesSaveUrlResultAsyncJobId.coder.json(value)
                case .complete(let value): try Dropbox.FilesSaveUrlResultComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

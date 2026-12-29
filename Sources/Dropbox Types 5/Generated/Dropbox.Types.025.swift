public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum AsyncCommonPollEmptyResult: Hashable, Sendable, JSON.Coded {
        indirect case inProgress(Dropbox.AsyncCommonPollEmptyResultInProgress)
        indirect case complete(Dropbox.AsyncCommonPollEmptyResultComplete)
        case other(JSON)
    }
}

extension Dropbox.AsyncCommonPollEmptyResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("in_progress") { return .inProgress(try Dropbox.AsyncCommonPollEmptyResultInProgress.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.AsyncCommonPollEmptyResultComplete.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inProgress(let value): try Dropbox.AsyncCommonPollEmptyResultInProgress.coder.json(value)
                case .complete(let value): try Dropbox.AsyncCommonPollEmptyResultComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

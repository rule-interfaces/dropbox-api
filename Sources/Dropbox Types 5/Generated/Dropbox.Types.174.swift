public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamAddSecondaryEmailResult: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.TeamAddSecondaryEmailResultSuccess)
        indirect case unavailable(Dropbox.TeamAddSecondaryEmailResultUnavailable)
        indirect case alreadyPending(Dropbox.TeamAddSecondaryEmailResultAlreadyPending)
        indirect case alreadyOwnedByUser(Dropbox.TeamAddSecondaryEmailResultAlreadyOwnedByUser)
        indirect case reachedLimit(Dropbox.TeamAddSecondaryEmailResultReachedLimit)
        indirect case transientError(Dropbox.TeamAddSecondaryEmailResultTransientError)
        indirect case tooManyUpdates(Dropbox.TeamAddSecondaryEmailResultTooManyUpdates)
        indirect case unknownError(Dropbox.TeamAddSecondaryEmailResultUnknownError)
        indirect case rateLimited(Dropbox.TeamAddSecondaryEmailResultRateLimited)
        case other(JSON)
    }
}

extension Dropbox.TeamAddSecondaryEmailResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.TeamAddSecondaryEmailResultSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unavailable") { return .unavailable(try Dropbox.TeamAddSecondaryEmailResultUnavailable.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("already_pending") { return .alreadyPending(try Dropbox.TeamAddSecondaryEmailResultAlreadyPending.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("already_owned_by_user") { return .alreadyOwnedByUser(try Dropbox.TeamAddSecondaryEmailResultAlreadyOwnedByUser.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("reached_limit") { return .reachedLimit(try Dropbox.TeamAddSecondaryEmailResultReachedLimit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("transient_error") { return .transientError(try Dropbox.TeamAddSecondaryEmailResultTransientError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("too_many_updates") { return .tooManyUpdates(try Dropbox.TeamAddSecondaryEmailResultTooManyUpdates.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unknown_error") { return .unknownError(try Dropbox.TeamAddSecondaryEmailResultUnknownError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("rate_limited") { return .rateLimited(try Dropbox.TeamAddSecondaryEmailResultRateLimited.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.TeamAddSecondaryEmailResultSuccess.coder.json(value)
                case .unavailable(let value): try Dropbox.TeamAddSecondaryEmailResultUnavailable.coder.json(value)
                case .alreadyPending(let value): try Dropbox.TeamAddSecondaryEmailResultAlreadyPending.coder.json(value)
                case .alreadyOwnedByUser(let value): try Dropbox.TeamAddSecondaryEmailResultAlreadyOwnedByUser.coder.json(value)
                case .reachedLimit(let value): try Dropbox.TeamAddSecondaryEmailResultReachedLimit.coder.json(value)
                case .transientError(let value): try Dropbox.TeamAddSecondaryEmailResultTransientError.coder.json(value)
                case .tooManyUpdates(let value): try Dropbox.TeamAddSecondaryEmailResultTooManyUpdates.coder.json(value)
                case .unknownError(let value): try Dropbox.TeamAddSecondaryEmailResultUnknownError.coder.json(value)
                case .rateLimited(let value): try Dropbox.TeamAddSecondaryEmailResultRateLimited.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

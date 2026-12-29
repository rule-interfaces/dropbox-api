public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperAddPaperDocUserResult: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.PaperAddPaperDocUserResultSuccess)
        indirect case unknownError(Dropbox.PaperAddPaperDocUserResultUnknownError)
        indirect case sharingOutsideTeamDisabled(Dropbox.PaperAddPaperDocUserResultSharingOutsideTeamDisabled)
        indirect case dailyLimitReached(Dropbox.PaperAddPaperDocUserResultDailyLimitReached)
        indirect case userIsOwner(Dropbox.PaperAddPaperDocUserResultUserIsOwner)
        indirect case failedUserDataRetrieval(Dropbox.PaperAddPaperDocUserResultFailedUserDataRetrieval)
        indirect case permissionAlreadyGranted(Dropbox.PaperAddPaperDocUserResultPermissionAlreadyGranted)
        case other(JSON)
    }
}

extension Dropbox.PaperAddPaperDocUserResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.PaperAddPaperDocUserResultSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unknown_error") { return .unknownError(try Dropbox.PaperAddPaperDocUserResultUnknownError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sharing_outside_team_disabled") {
                    return .sharingOutsideTeamDisabled(try Dropbox.PaperAddPaperDocUserResultSharingOutsideTeamDisabled.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("daily_limit_reached") { return .dailyLimitReached(try Dropbox.PaperAddPaperDocUserResultDailyLimitReached.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_is_owner") { return .userIsOwner(try Dropbox.PaperAddPaperDocUserResultUserIsOwner.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failed_user_data_retrieval") {
                    return .failedUserDataRetrieval(try Dropbox.PaperAddPaperDocUserResultFailedUserDataRetrieval.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("permission_already_granted") {
                    return .permissionAlreadyGranted(try Dropbox.PaperAddPaperDocUserResultPermissionAlreadyGranted.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.PaperAddPaperDocUserResultSuccess.coder.json(value)
                case .unknownError(let value): try Dropbox.PaperAddPaperDocUserResultUnknownError.coder.json(value)
                case .sharingOutsideTeamDisabled(let value): try Dropbox.PaperAddPaperDocUserResultSharingOutsideTeamDisabled.coder.json(value)
                case .dailyLimitReached(let value): try Dropbox.PaperAddPaperDocUserResultDailyLimitReached.coder.json(value)
                case .userIsOwner(let value): try Dropbox.PaperAddPaperDocUserResultUserIsOwner.coder.json(value)
                case .failedUserDataRetrieval(let value): try Dropbox.PaperAddPaperDocUserResultFailedUserDataRetrieval.coder.json(value)
                case .permissionAlreadyGranted(let value): try Dropbox.PaperAddPaperDocUserResultPermissionAlreadyGranted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

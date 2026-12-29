public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamTeamFolderSpaceLimitNotificationTargetRequest: Hashable, Sendable, JSON.Coded {
        indirect case admins(Dropbox.TeamTeamFolderSpaceLimitNotificationTargetAdmins)
        indirect case editors(Dropbox.TeamTeamFolderSpaceLimitNotificationTargetEditors)
        indirect case both(Dropbox.TeamTeamFolderSpaceLimitNotificationTargetBoth)
        indirect case silent(Dropbox.TeamTeamFolderSpaceLimitNotificationTargetSilent)
        case other(JSON)
    }
}

extension Dropbox.TeamTeamFolderSpaceLimitNotificationTargetRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("admins") { return .admins(try Dropbox.TeamTeamFolderSpaceLimitNotificationTargetAdmins.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("editors") { return .editors(try Dropbox.TeamTeamFolderSpaceLimitNotificationTargetEditors.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("both") { return .both(try Dropbox.TeamTeamFolderSpaceLimitNotificationTargetBoth.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("silent") { return .silent(try Dropbox.TeamTeamFolderSpaceLimitNotificationTargetSilent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .admins(let value): try Dropbox.TeamTeamFolderSpaceLimitNotificationTargetAdmins.coder.json(value)
                case .editors(let value): try Dropbox.TeamTeamFolderSpaceLimitNotificationTargetEditors.coder.json(value)
                case .both(let value): try Dropbox.TeamTeamFolderSpaceLimitNotificationTargetBoth.coder.json(value)
                case .silent(let value): try Dropbox.TeamTeamFolderSpaceLimitNotificationTargetSilent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

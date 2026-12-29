public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogTeamFolderNotificationTarget: Hashable, Sendable, JSON.Coded {
        indirect case admins(Dropbox.TeamLogTeamFolderNotificationTargetAdmins)
        indirect case both(Dropbox.TeamLogTeamFolderNotificationTargetBoth)
        indirect case editors(Dropbox.TeamLogTeamFolderNotificationTargetEditors)
        indirect case silent(Dropbox.TeamLogTeamFolderNotificationTargetSilent)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTeamFolderNotificationTarget {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("admins") { return .admins(try Dropbox.TeamLogTeamFolderNotificationTargetAdmins.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("both") { return .both(try Dropbox.TeamLogTeamFolderNotificationTargetBoth.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("editors") { return .editors(try Dropbox.TeamLogTeamFolderNotificationTargetEditors.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("silent") { return .silent(try Dropbox.TeamLogTeamFolderNotificationTargetSilent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .admins(let value): try Dropbox.TeamLogTeamFolderNotificationTargetAdmins.coder.json(value)
                case .both(let value): try Dropbox.TeamLogTeamFolderNotificationTargetBoth.coder.json(value)
                case .editors(let value): try Dropbox.TeamLogTeamFolderNotificationTargetEditors.coder.json(value)
                case .silent(let value): try Dropbox.TeamLogTeamFolderNotificationTargetSilent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

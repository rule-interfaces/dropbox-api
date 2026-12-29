public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogMemberRemoveActionType: Hashable, Sendable, JSON.Coded {
        indirect case delete(Dropbox.TeamLogMemberRemoveActionTypeDelete)
        indirect case leave(Dropbox.TeamLogMemberRemoveActionTypeLeave)
        indirect case offboard(Dropbox.TeamLogMemberRemoveActionTypeOffboard)
        indirect case offboardAndRetainTeamFolders(Dropbox.TeamLogMemberRemoveActionTypeOffboardAndRetainTeamFolders)
        case other(JSON)
    }
}

extension Dropbox.TeamLogMemberRemoveActionType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("delete") { return .delete(try Dropbox.TeamLogMemberRemoveActionTypeDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("leave") { return .leave(try Dropbox.TeamLogMemberRemoveActionTypeLeave.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("offboard") { return .offboard(try Dropbox.TeamLogMemberRemoveActionTypeOffboard.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("offboard_and_retain_team_folders") {
                    return .offboardAndRetainTeamFolders(try Dropbox.TeamLogMemberRemoveActionTypeOffboardAndRetainTeamFolders.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .delete(let value): try Dropbox.TeamLogMemberRemoveActionTypeDelete.coder.json(value)
                case .leave(let value): try Dropbox.TeamLogMemberRemoveActionTypeLeave.coder.json(value)
                case .offboard(let value): try Dropbox.TeamLogMemberRemoveActionTypeOffboard.coder.json(value)
                case .offboardAndRetainTeamFolders(let value): try Dropbox.TeamLogMemberRemoveActionTypeOffboardAndRetainTeamFolders.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

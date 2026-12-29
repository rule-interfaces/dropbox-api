public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogParticipantLogInfo: Hashable, Sendable, JSON.Coded {
        indirect case group(Dropbox.TeamLogParticipantLogInfoGroup)
        indirect case user(Dropbox.TeamLogParticipantLogInfoUser)
        case other(JSON)
    }
}

extension Dropbox.TeamLogParticipantLogInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("group") { return .group(try Dropbox.TeamLogParticipantLogInfoGroup.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user") { return .user(try Dropbox.TeamLogParticipantLogInfoUser.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .group(let value): try Dropbox.TeamLogParticipantLogInfoGroup.coder.json(value)
                case .user(let value): try Dropbox.TeamLogParticipantLogInfoUser.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

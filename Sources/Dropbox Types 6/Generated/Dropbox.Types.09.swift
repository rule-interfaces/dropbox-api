public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogGroupJoinPolicy: Hashable, Sendable, JSON.Coded {
        indirect case open(Dropbox.TeamLogGroupJoinPolicyOpen)
        indirect case requestToJoin(Dropbox.TeamLogGroupJoinPolicyRequestToJoin)
        case other(JSON)
    }
}

extension Dropbox.TeamLogGroupJoinPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("open") { return .open(try Dropbox.TeamLogGroupJoinPolicyOpen.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("request_to_join") { return .requestToJoin(try Dropbox.TeamLogGroupJoinPolicyRequestToJoin.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .open(let value): try Dropbox.TeamLogGroupJoinPolicyOpen.coder.json(value)
                case .requestToJoin(let value): try Dropbox.TeamLogGroupJoinPolicyRequestToJoin.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

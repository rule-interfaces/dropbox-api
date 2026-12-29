public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogDashConnectorStatus: Hashable, Sendable, JSON.Coded {
        indirect case fail(Dropbox.TeamLogDashConnectorStatusFail)
        indirect case success(Dropbox.TeamLogDashConnectorStatusSuccess)
        case other(JSON)
    }
}

extension Dropbox.TeamLogDashConnectorStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("fail") { return .fail(try Dropbox.TeamLogDashConnectorStatusFail.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.TeamLogDashConnectorStatusSuccess.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fail(let value): try Dropbox.TeamLogDashConnectorStatusFail.coder.json(value)
                case .success(let value): try Dropbox.TeamLogDashConnectorStatusSuccess.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

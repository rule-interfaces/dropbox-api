public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAccountCaptureAvailability: Hashable, Sendable, JSON.Coded {
        indirect case available(Dropbox.TeamLogAccountCaptureAvailabilityAvailable)
        indirect case unavailable(Dropbox.TeamLogAccountCaptureAvailabilityUnavailable)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAccountCaptureAvailability {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("available") { return .available(try Dropbox.TeamLogAccountCaptureAvailabilityAvailable.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unavailable") { return .unavailable(try Dropbox.TeamLogAccountCaptureAvailabilityUnavailable.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .available(let value): try Dropbox.TeamLogAccountCaptureAvailabilityAvailable.coder.json(value)
                case .unavailable(let value): try Dropbox.TeamLogAccountCaptureAvailabilityUnavailable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

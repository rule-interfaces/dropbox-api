public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogDashStackType: Hashable, Sendable, JSON.Coded {
        indirect case cypress(Dropbox.TeamLogDashStackTypeCypress)
        indirect case referenceContainer(Dropbox.TeamLogDashStackTypeReferenceContainer)
        indirect case unknown(Dropbox.TeamLogDashStackTypeUnknown)
        case other(JSON)
    }
}

extension Dropbox.TeamLogDashStackType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("cypress") { return .cypress(try Dropbox.TeamLogDashStackTypeCypress.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("reference_container") { return .referenceContainer(try Dropbox.TeamLogDashStackTypeReferenceContainer.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unknown") { return .unknown(try Dropbox.TeamLogDashStackTypeUnknown.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cypress(let value): try Dropbox.TeamLogDashStackTypeCypress.coder.json(value)
                case .referenceContainer(let value): try Dropbox.TeamLogDashStackTypeReferenceContainer.coder.json(value)
                case .unknown(let value): try Dropbox.TeamLogDashStackTypeUnknown.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

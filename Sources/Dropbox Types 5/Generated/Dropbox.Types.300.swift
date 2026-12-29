public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogClassificationType: Hashable, Sendable, JSON.Coded {
        indirect case personalInformation(Dropbox.TeamLogClassificationTypePersonalInformation)
        indirect case pii(Dropbox.TeamLogClassificationTypePii)
        case other(JSON)
    }
}

extension Dropbox.TeamLogClassificationType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("personal_information") { return .personalInformation(try Dropbox.TeamLogClassificationTypePersonalInformation.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("pii") { return .pii(try Dropbox.TeamLogClassificationTypePii.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .personalInformation(let value): try Dropbox.TeamLogClassificationTypePersonalInformation.coder.json(value)
                case .pii(let value): try Dropbox.TeamLogClassificationTypePii.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

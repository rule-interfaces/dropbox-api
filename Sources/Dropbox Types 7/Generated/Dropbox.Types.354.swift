public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogPlacementRestriction: Hashable, Sendable, JSON.Coded {
        indirect case australiaOnly(Dropbox.TeamLogPlacementRestrictionAustraliaOnly)
        indirect case canadaOnly(Dropbox.TeamLogPlacementRestrictionCanadaOnly)
        indirect case europeOnly(Dropbox.TeamLogPlacementRestrictionEuropeOnly)
        indirect case japanOnly(Dropbox.TeamLogPlacementRestrictionJapanOnly)
        indirect case none(Dropbox.TeamLogPlacementRestrictionNone)
        indirect case ukOnly(Dropbox.TeamLogPlacementRestrictionUkOnly)
        indirect case usS3Only(Dropbox.TeamLogPlacementRestrictionUsS3Only)
        case other(JSON)
    }
}

extension Dropbox.TeamLogPlacementRestriction {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("australia_only") { return .australiaOnly(try Dropbox.TeamLogPlacementRestrictionAustraliaOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("canada_only") { return .canadaOnly(try Dropbox.TeamLogPlacementRestrictionCanadaOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("europe_only") { return .europeOnly(try Dropbox.TeamLogPlacementRestrictionEuropeOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("japan_only") { return .japanOnly(try Dropbox.TeamLogPlacementRestrictionJapanOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("none") { return .none(try Dropbox.TeamLogPlacementRestrictionNone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("uk_only") { return .ukOnly(try Dropbox.TeamLogPlacementRestrictionUkOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("us_s3_only") { return .usS3Only(try Dropbox.TeamLogPlacementRestrictionUsS3Only.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .australiaOnly(let value): try Dropbox.TeamLogPlacementRestrictionAustraliaOnly.coder.json(value)
                case .canadaOnly(let value): try Dropbox.TeamLogPlacementRestrictionCanadaOnly.coder.json(value)
                case .europeOnly(let value): try Dropbox.TeamLogPlacementRestrictionEuropeOnly.coder.json(value)
                case .japanOnly(let value): try Dropbox.TeamLogPlacementRestrictionJapanOnly.coder.json(value)
                case .none(let value): try Dropbox.TeamLogPlacementRestrictionNone.coder.json(value)
                case .ukOnly(let value): try Dropbox.TeamLogPlacementRestrictionUkOnly.coder.json(value)
                case .usS3Only(let value): try Dropbox.TeamLogPlacementRestrictionUsS3Only.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

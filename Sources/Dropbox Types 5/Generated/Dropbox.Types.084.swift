public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLegalHoldStatus: Hashable, Sendable, JSON.Coded {
        indirect case active(Dropbox.TeamLegalHoldStatusActive)
        indirect case released(Dropbox.TeamLegalHoldStatusReleased)
        indirect case activating(Dropbox.TeamLegalHoldStatusActivating)
        indirect case updating(Dropbox.TeamLegalHoldStatusUpdating)
        indirect case exporting(Dropbox.TeamLegalHoldStatusExporting)
        indirect case releasing(Dropbox.TeamLegalHoldStatusReleasing)
        case other(JSON)
    }
}

extension Dropbox.TeamLegalHoldStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("active") { return .active(try Dropbox.TeamLegalHoldStatusActive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("released") { return .released(try Dropbox.TeamLegalHoldStatusReleased.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("activating") { return .activating(try Dropbox.TeamLegalHoldStatusActivating.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("updating") { return .updating(try Dropbox.TeamLegalHoldStatusUpdating.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("exporting") { return .exporting(try Dropbox.TeamLegalHoldStatusExporting.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("releasing") { return .releasing(try Dropbox.TeamLegalHoldStatusReleasing.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .active(let value): try Dropbox.TeamLegalHoldStatusActive.coder.json(value)
                case .released(let value): try Dropbox.TeamLegalHoldStatusReleased.coder.json(value)
                case .activating(let value): try Dropbox.TeamLegalHoldStatusActivating.coder.json(value)
                case .updating(let value): try Dropbox.TeamLegalHoldStatusUpdating.coder.json(value)
                case .exporting(let value): try Dropbox.TeamLegalHoldStatusExporting.coder.json(value)
                case .releasing(let value): try Dropbox.TeamLegalHoldStatusReleasing.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

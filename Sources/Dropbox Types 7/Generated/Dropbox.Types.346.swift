public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogProtectReportSection: Hashable, Sendable, JSON.Coded {
        indirect case items(Dropbox.TeamLogProtectReportSectionItems)
        indirect case overviewOther(Dropbox.TeamLogProtectReportSectionOverviewOther)
        indirect case ownedExternally(Dropbox.TeamLogProtectReportSectionOwnedExternally)
        indirect case ownedInternally(Dropbox.TeamLogProtectReportSectionOwnedInternally)
        case other(JSON)
    }
}

extension Dropbox.TeamLogProtectReportSection {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("items") { return .items(try Dropbox.TeamLogProtectReportSectionItems.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("overview_other") { return .overviewOther(try Dropbox.TeamLogProtectReportSectionOverviewOther.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("owned_externally") { return .ownedExternally(try Dropbox.TeamLogProtectReportSectionOwnedExternally.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("owned_internally") { return .ownedInternally(try Dropbox.TeamLogProtectReportSectionOwnedInternally.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .items(let value): try Dropbox.TeamLogProtectReportSectionItems.coder.json(value)
                case .overviewOther(let value): try Dropbox.TeamLogProtectReportSectionOverviewOther.coder.json(value)
                case .ownedExternally(let value): try Dropbox.TeamLogProtectReportSectionOwnedExternally.coder.json(value)
                case .ownedInternally(let value): try Dropbox.TeamLogProtectReportSectionOwnedInternally.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

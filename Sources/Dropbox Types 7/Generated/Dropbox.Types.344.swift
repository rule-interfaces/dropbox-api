public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogProtectReportCategory: Hashable, Sendable, JSON.Coded {
        indirect case overview(Dropbox.TeamLogProtectReportCategoryOverview)
        indirect case staleAccess(Dropbox.TeamLogProtectReportCategoryStaleAccess)
        case other(JSON)
    }
}

extension Dropbox.TeamLogProtectReportCategory {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("overview") { return .overview(try Dropbox.TeamLogProtectReportCategoryOverview.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("stale_access") { return .staleAccess(try Dropbox.TeamLogProtectReportCategoryStaleAccess.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .overview(let value): try Dropbox.TeamLogProtectReportCategoryOverview.coder.json(value)
                case .staleAccess(let value): try Dropbox.TeamLogProtectReportCategoryStaleAccess.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

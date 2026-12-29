import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricInternalModifiedOver5YearsCompany: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsCompany.Tag

        public init() {
            self.tag = .internalModifiedOver5YearsCompany
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsCompany.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsCompany.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsCompany {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalModifiedOver5YearsCompany = "internal_modified_over_5_years_company"
    }
}

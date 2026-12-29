import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricInternalModifiedOver2YearsCompany: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsCompany.Tag

        public init() {
            self.tag = .internalModifiedOver2YearsCompany
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsCompany.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsCompany.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsCompany {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalModifiedOver2YearsCompany = "internal_modified_over_2_years_company"
    }
}

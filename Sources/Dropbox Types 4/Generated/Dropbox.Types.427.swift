import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricInternalModifiedOver3YearsCompany: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsCompany.Tag

        public init() {
            self.tag = .internalModifiedOver3YearsCompany
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsCompany.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsCompany.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsCompany {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalModifiedOver3YearsCompany = "internal_modified_over_3_years_company"
    }
}

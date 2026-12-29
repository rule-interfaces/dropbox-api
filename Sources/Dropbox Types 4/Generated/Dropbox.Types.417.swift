import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricInternalModifiedOver1YearCompany: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearCompany.Tag

        public init() {
            self.tag = .internalModifiedOver1YearCompany
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearCompany.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearCompany.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearCompany {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalModifiedOver1YearCompany = "internal_modified_over_1_year_company"
    }
}

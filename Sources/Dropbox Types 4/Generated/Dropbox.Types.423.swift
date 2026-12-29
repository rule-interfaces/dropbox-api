import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricInternalModifiedOver2YearsOutside: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsOutside.Tag

        public init() {
            self.tag = .internalModifiedOver2YearsOutside
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsOutside.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsOutside.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsOutside {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalModifiedOver2YearsOutside = "internal_modified_over_2_years_outside"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricInternalModifiedOver5YearsOutside: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsOutside.Tag

        public init() {
            self.tag = .internalModifiedOver5YearsOutside
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsOutside.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsOutside.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsOutside {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalModifiedOver5YearsOutside = "internal_modified_over_5_years_outside"
    }
}

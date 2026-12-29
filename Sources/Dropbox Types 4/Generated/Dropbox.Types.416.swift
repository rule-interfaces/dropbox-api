import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricInternalModifiedOver1Year: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver1Year.Tag

        public init() {
            self.tag = .internalModifiedOver1Year
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver1Year.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver1Year.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver1Year {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalModifiedOver1Year = "internal_modified_over_1_year"
    }
}

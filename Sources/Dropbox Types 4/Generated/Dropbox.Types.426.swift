import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricInternalModifiedOver3Years: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver3Years.Tag

        public init() {
            self.tag = .internalModifiedOver3Years
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver3Years.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver3Years.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver3Years {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalModifiedOver3Years = "internal_modified_over_3_years"
    }
}

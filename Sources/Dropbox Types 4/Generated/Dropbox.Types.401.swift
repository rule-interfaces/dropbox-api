import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricExternalModifiedOver3Years: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricExternalModifiedOver3Years.Tag

        public init() {
            self.tag = .externalModifiedOver3Years
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricExternalModifiedOver3Years.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricExternalModifiedOver3Years.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricExternalModifiedOver3Years {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalModifiedOver3Years = "external_modified_over_3_years"
    }
}

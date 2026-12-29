import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricExternalModifiedOver1YearOutside: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearOutside.Tag

        public init() {
            self.tag = .externalModifiedOver1YearOutside
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearOutside.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearOutside.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearOutside {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalModifiedOver1YearOutside = "external_modified_over_1_year_outside"
    }
}

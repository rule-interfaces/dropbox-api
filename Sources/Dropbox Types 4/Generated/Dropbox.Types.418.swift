import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricInternalModifiedOver1YearOutside: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearOutside.Tag

        public init() {
            self.tag = .internalModifiedOver1YearOutside
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearOutside.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearOutside.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearOutside {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalModifiedOver1YearOutside = "internal_modified_over_1_year_outside"
    }
}

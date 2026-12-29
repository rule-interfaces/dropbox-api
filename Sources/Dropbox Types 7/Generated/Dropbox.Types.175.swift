import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectReportViewDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectReportViewDetails.Tag
        public var reportCategory: Dropbox.TeamLogProtectReportCategory
        public var reportMetric: Dropbox.TeamLogProtectReportMetric?
        public var reportSection: Dropbox.TeamLogProtectReportSection?

        public init(reportCategory: Dropbox.TeamLogProtectReportCategory, reportMetric: Dropbox.TeamLogProtectReportMetric? = nil, reportSection: Dropbox.TeamLogProtectReportSection? = nil) {
            self.reportCategory = reportCategory
            self.reportMetric = reportMetric
            self.reportSection = reportSection
            self.tag = .protectReportViewDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsProtectReportViewDetails.Tag,
            reportCategory: Dropbox.TeamLogProtectReportCategory,
            reportMetric: Dropbox.TeamLogProtectReportMetric?,
            reportSection: Dropbox.TeamLogProtectReportSection?
        ) {
            self.tag = tag
            self.reportCategory = reportCategory
            self.reportMetric = reportMetric
            self.reportSection = reportSection
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectReportViewDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectReportViewDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectReportViewDetails = "protect_report_view_details"
    }
}

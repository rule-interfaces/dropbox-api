import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeOutdatedLinkViewCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeOutdatedLinkViewCreateReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .outdatedLinkViewCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeOutdatedLinkViewCreateReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeOutdatedLinkViewCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeOutdatedLinkViewCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outdatedLinkViewCreateReport = "outdated_link_view_create_report"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeOutdatedLinkViewReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeOutdatedLinkViewReportFailed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .outdatedLinkViewReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeOutdatedLinkViewReportFailed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeOutdatedLinkViewReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeOutdatedLinkViewReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outdatedLinkViewReportFailed = "outdated_link_view_report_failed"
    }
}

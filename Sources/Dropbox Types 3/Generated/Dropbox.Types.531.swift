import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeExportMembersReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeExportMembersReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .exportMembersReport
        }

        private init(tag: Dropbox.TeamLogEventTypeExportMembersReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeExportMembersReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeExportMembersReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exportMembersReport = "export_members_report"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeExportMembersReportFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeExportMembersReportFail.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .exportMembersReportFail
        }

        private init(tag: Dropbox.TeamLogEventTypeExportMembersReportFail.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeExportMembersReportFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeExportMembersReportFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exportMembersReportFail = "export_members_report_fail"
    }
}

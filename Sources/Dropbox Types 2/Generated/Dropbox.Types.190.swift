import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgExportMembersReportFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgExportMembersReportFail.Tag

        public init() {
            self.tag = .exportMembersReportFail
        }

        private init(tag: Dropbox.TeamLogEventTypeArgExportMembersReportFail.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgExportMembersReportFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgExportMembersReportFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exportMembersReportFail = "export_members_report_fail"
    }
}

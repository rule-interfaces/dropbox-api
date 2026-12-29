import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgExportMembersReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgExportMembersReport.Tag

        public init() {
            self.tag = .exportMembersReport
        }

        private init(tag: Dropbox.TeamLogEventTypeArgExportMembersReport.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgExportMembersReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgExportMembersReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exportMembersReport = "export_members_report"
    }
}

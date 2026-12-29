import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSmartSyncCreateAdminPrivilegeReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSmartSyncCreateAdminPrivilegeReport.Tag

        public init() {
            self.tag = .smartSyncCreateAdminPrivilegeReport
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSmartSyncCreateAdminPrivilegeReport.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSmartSyncCreateAdminPrivilegeReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSmartSyncCreateAdminPrivilegeReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartSyncCreateAdminPrivilegeReport = "smart_sync_create_admin_privilege_report"
    }
}

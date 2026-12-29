import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSmartSyncCreateAdminPrivilegeReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSmartSyncCreateAdminPrivilegeReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .smartSyncCreateAdminPrivilegeReport
        }

        private init(tag: Dropbox.TeamLogEventTypeSmartSyncCreateAdminPrivilegeReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSmartSyncCreateAdminPrivilegeReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSmartSyncCreateAdminPrivilegeReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartSyncCreateAdminPrivilegeReport = "smart_sync_create_admin_privilege_report"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSmartSyncCreateAdminPrivilegeReportDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSmartSyncCreateAdminPrivilegeReportDetails.Tag

        public init() {
            self.tag = .smartSyncCreateAdminPrivilegeReportDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSmartSyncCreateAdminPrivilegeReportDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSmartSyncCreateAdminPrivilegeReportDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSmartSyncCreateAdminPrivilegeReportDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartSyncCreateAdminPrivilegeReportDetails = "smart_sync_create_admin_privilege_report_details"
    }
}

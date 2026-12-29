import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAppPermissionsChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAppPermissionsChangedDetails.Tag
        public var newValue: Dropbox.TeamLogAdminConsoleAppPolicy
        public var previousValue: Dropbox.TeamLogAdminConsoleAppPolicy
        public var appName: String?
        public var permission: Dropbox.TeamLogAdminConsoleAppPermission?

        public init(
            newValue: Dropbox.TeamLogAdminConsoleAppPolicy,
            previousValue: Dropbox.TeamLogAdminConsoleAppPolicy,
            appName: String? = nil,
            permission: Dropbox.TeamLogAdminConsoleAppPermission? = nil
        ) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.appName = appName
            self.permission = permission
            self.tag = .appPermissionsChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsAppPermissionsChangedDetails.Tag,
            newValue: Dropbox.TeamLogAdminConsoleAppPolicy,
            previousValue: Dropbox.TeamLogAdminConsoleAppPolicy,
            appName: String?,
            permission: Dropbox.TeamLogAdminConsoleAppPermission?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
            self.appName = appName
            self.permission = permission
        }
    }
}

extension Dropbox.TeamLogEventDetailsAppPermissionsChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAppPermissionsChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appPermissionsChangedDetails = "app_permissions_changed_details"
    }
}

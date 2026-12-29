import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAppBlockedByPermissionsDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAppBlockedByPermissionsDetails.Tag
        public var appInfo: Dropbox.TeamLogAppLogInfo

        public init(appInfo: Dropbox.TeamLogAppLogInfo) {
            self.appInfo = appInfo
            self.tag = .appBlockedByPermissionsDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAppBlockedByPermissionsDetails.Tag, appInfo: Dropbox.TeamLogAppLogInfo) {
            self.tag = tag
            self.appInfo = appInfo
        }
    }
}

extension Dropbox.TeamLogEventDetailsAppBlockedByPermissionsDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAppBlockedByPermissionsDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBlockedByPermissionsDetails = "app_blocked_by_permissions_details"
    }
}

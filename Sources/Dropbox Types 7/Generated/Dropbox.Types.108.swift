import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAppUnlinkUserDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAppUnlinkUserDetails.Tag
        public var appInfo: Dropbox.TeamLogAppLogInfo

        public init(appInfo: Dropbox.TeamLogAppLogInfo) {
            self.appInfo = appInfo
            self.tag = .appUnlinkUserDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAppUnlinkUserDetails.Tag, appInfo: Dropbox.TeamLogAppLogInfo) {
            self.tag = tag
            self.appInfo = appInfo
        }
    }
}

extension Dropbox.TeamLogEventDetailsAppUnlinkUserDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAppUnlinkUserDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appUnlinkUserDetails = "app_unlink_user_details"
    }
}

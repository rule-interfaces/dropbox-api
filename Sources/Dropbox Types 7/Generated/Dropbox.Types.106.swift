import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAppLinkUserDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAppLinkUserDetails.Tag
        public var appInfo: Dropbox.TeamLogAppLogInfo

        public init(appInfo: Dropbox.TeamLogAppLogInfo) {
            self.appInfo = appInfo
            self.tag = .appLinkUserDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAppLinkUserDetails.Tag, appInfo: Dropbox.TeamLogAppLogInfo) {
            self.tag = tag
            self.appInfo = appInfo
        }
    }
}

extension Dropbox.TeamLogEventDetailsAppLinkUserDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAppLinkUserDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appLinkUserDetails = "app_link_user_details"
    }
}

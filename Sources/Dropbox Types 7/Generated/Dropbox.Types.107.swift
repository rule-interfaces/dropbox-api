import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAppUnlinkTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAppUnlinkTeamDetails.Tag
        public var appInfo: Dropbox.TeamLogAppLogInfo

        public init(appInfo: Dropbox.TeamLogAppLogInfo) {
            self.appInfo = appInfo
            self.tag = .appUnlinkTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAppUnlinkTeamDetails.Tag, appInfo: Dropbox.TeamLogAppLogInfo) {
            self.tag = tag
            self.appInfo = appInfo
        }
    }
}

extension Dropbox.TeamLogEventDetailsAppUnlinkTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAppUnlinkTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appUnlinkTeamDetails = "app_unlink_team_details"
    }
}

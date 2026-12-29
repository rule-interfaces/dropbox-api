import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAppUnlinkTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAppUnlinkTeam.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .appUnlinkTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeAppUnlinkTeam.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAppUnlinkTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAppUnlinkTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appUnlinkTeam = "app_unlink_team"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAppUnlinkUser: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAppUnlinkUser.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .appUnlinkUser
        }

        private init(tag: Dropbox.TeamLogEventTypeAppUnlinkUser.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAppUnlinkUser.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAppUnlinkUser {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appUnlinkUser = "app_unlink_user"
    }
}

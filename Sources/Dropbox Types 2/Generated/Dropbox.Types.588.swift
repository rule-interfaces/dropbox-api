import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAppLinkTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAppLinkTeam.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .appLinkTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeAppLinkTeam.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAppLinkTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAppLinkTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appLinkTeam = "app_link_team"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAppLinkUser: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAppLinkUser.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .appLinkUser
        }

        private init(tag: Dropbox.TeamLogEventTypeAppLinkUser.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAppLinkUser.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAppLinkUser {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appLinkUser = "app_link_user"
    }
}

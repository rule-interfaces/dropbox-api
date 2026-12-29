import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryTeamProfile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryTeamProfile.Tag

        public init() {
            self.tag = .teamProfile
        }

        private init(tag: Dropbox.TeamLogEventCategoryTeamProfile.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryTeamProfile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryTeamProfile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfile = "team_profile"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryTfa: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryTfa.Tag

        public init() {
            self.tag = .tfa
        }

        private init(tag: Dropbox.TeamLogEventCategoryTfa.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryTfa.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryTfa {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfa
    }
}

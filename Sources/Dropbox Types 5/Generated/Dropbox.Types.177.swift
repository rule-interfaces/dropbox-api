import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddResultFreeTeamMemberLimitReached: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddResultFreeTeamMemberLimitReached.Tag
        public var freeTeamMemberLimitReached: String?

        public init(freeTeamMemberLimitReached: String? = nil) {
            self.freeTeamMemberLimitReached = freeTeamMemberLimitReached
            self.tag = .freeTeamMemberLimitReached
        }

        private init(tag: Dropbox.TeamMemberAddResultFreeTeamMemberLimitReached.Tag, freeTeamMemberLimitReached: String?) {
            self.tag = tag
            self.freeTeamMemberLimitReached = freeTeamMemberLimitReached
        }
    }
}

extension Dropbox.TeamMemberAddResultFreeTeamMemberLimitReached.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddResultFreeTeamMemberLimitReached {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case freeTeamMemberLimitReached = "free_team_member_limit_reached"
    }
}

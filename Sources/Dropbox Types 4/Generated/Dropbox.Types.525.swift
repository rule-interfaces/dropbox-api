import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogReplayAddingPeoplePolicyTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogReplayAddingPeoplePolicyTeamOnly.Tag

        public init() {
            self.tag = .teamOnly
        }

        private init(tag: Dropbox.TeamLogReplayAddingPeoplePolicyTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogReplayAddingPeoplePolicyTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogReplayAddingPeoplePolicyTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamOnly = "team_only"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogReplaySharingPolicyAnyone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogReplaySharingPolicyAnyone.Tag

        public init() {
            self.tag = .anyone
        }

        private init(tag: Dropbox.TeamLogReplaySharingPolicyAnyone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogReplaySharingPolicyAnyone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogReplaySharingPolicyAnyone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anyone
    }
}

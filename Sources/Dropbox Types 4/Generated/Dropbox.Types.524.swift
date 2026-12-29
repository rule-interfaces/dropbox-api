import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogReplayAddingPeoplePolicyTeamAndAllowlist: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogReplayAddingPeoplePolicyTeamAndAllowlist.Tag

        public init() {
            self.tag = .teamAndAllowlist
        }

        private init(tag: Dropbox.TeamLogReplayAddingPeoplePolicyTeamAndAllowlist.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogReplayAddingPeoplePolicyTeamAndAllowlist.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogReplayAddingPeoplePolicyTeamAndAllowlist {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamAndAllowlist = "team_and_allowlist"
    }
}

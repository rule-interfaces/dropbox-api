import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogReplaySharingPolicyTeamAndAllowlist: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogReplaySharingPolicyTeamAndAllowlist.Tag

        public init() {
            self.tag = .teamAndAllowlist
        }

        private init(tag: Dropbox.TeamLogReplaySharingPolicyTeamAndAllowlist.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogReplaySharingPolicyTeamAndAllowlist.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogReplaySharingPolicyTeamAndAllowlist {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamAndAllowlist = "team_and_allowlist"
    }
}

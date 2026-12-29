import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperMemberPolicyTeamAndExplicitlyShared: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperMemberPolicyTeamAndExplicitlyShared.Tag

        public init() {
            self.tag = .teamAndExplicitlyShared
        }

        private init(tag: Dropbox.TeamLogPaperMemberPolicyTeamAndExplicitlyShared.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperMemberPolicyTeamAndExplicitlyShared.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperMemberPolicyTeamAndExplicitlyShared {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamAndExplicitlyShared = "team_and_explicitly_shared"
    }
}

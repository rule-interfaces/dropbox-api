import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryTeamPolicies: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryTeamPolicies.Tag

        public init() {
            self.tag = .teamPolicies
        }

        private init(tag: Dropbox.TeamLogEventCategoryTeamPolicies.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryTeamPolicies.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryTeamPolicies {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamPolicies = "team_policies"
    }
}

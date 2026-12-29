import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSharedLinkCreatePolicyDefaultTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultTeamOnly.Tag

        public init() {
            self.tag = .defaultTeamOnly
        }

        private init(tag: Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSharedLinkCreatePolicyDefaultTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultTeamOnly = "default_team_only"
    }
}

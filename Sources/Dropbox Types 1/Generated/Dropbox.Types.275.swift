import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingShareFolderErrorTeamPolicyDisallowsMemberPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingShareFolderErrorTeamPolicyDisallowsMemberPolicy.Tag

        public init() {
            self.tag = .teamPolicyDisallowsMemberPolicy
        }

        private init(tag: Dropbox.SharingShareFolderErrorTeamPolicyDisallowsMemberPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingShareFolderErrorTeamPolicyDisallowsMemberPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingShareFolderErrorTeamPolicyDisallowsMemberPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamPolicyDisallowsMemberPolicy = "team_policy_disallows_member_policy"
    }
}

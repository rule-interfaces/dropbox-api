import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesRolloutMethodAddMemberToExceptions: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesRolloutMethodAddMemberToExceptions.Tag

        public init() {
            self.tag = .addMemberToExceptions
        }

        private init(tag: Dropbox.TeamPoliciesRolloutMethodAddMemberToExceptions.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesRolloutMethodAddMemberToExceptions.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesRolloutMethodAddMemberToExceptions {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addMemberToExceptions = "add_member_to_exceptions"
    }
}

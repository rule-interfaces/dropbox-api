import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesTopLevelContentPolicyAdminOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesTopLevelContentPolicyAdminOnly.Tag

        public init() {
            self.tag = .adminOnly
        }

        private init(tag: Dropbox.TeamPoliciesTopLevelContentPolicyAdminOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesTopLevelContentPolicyAdminOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesTopLevelContentPolicyAdminOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminOnly = "admin_only"
    }
}

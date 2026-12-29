import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesTopLevelContentPolicyEveryone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesTopLevelContentPolicyEveryone.Tag

        public init() {
            self.tag = .everyone
        }

        private init(tag: Dropbox.TeamPoliciesTopLevelContentPolicyEveryone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesTopLevelContentPolicyEveryone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesTopLevelContentPolicyEveryone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case everyone
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSmartSyncPolicyLocal: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSmartSyncPolicyLocal.Tag

        public init() {
            self.tag = .local
        }

        private init(tag: Dropbox.TeamPoliciesSmartSyncPolicyLocal.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSmartSyncPolicyLocal.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSmartSyncPolicyLocal {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case local
    }
}

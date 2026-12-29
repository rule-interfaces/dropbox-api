import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSmartSyncPolicyOnDemand: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSmartSyncPolicyOnDemand.Tag

        public init() {
            self.tag = .onDemand
        }

        private init(tag: Dropbox.TeamPoliciesSmartSyncPolicyOnDemand.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSmartSyncPolicyOnDemand.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSmartSyncPolicyOnDemand {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onDemand = "on_demand"
    }
}

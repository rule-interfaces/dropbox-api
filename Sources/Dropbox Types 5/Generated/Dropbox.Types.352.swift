import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSmarterSmartSyncPolicyStateEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSmarterSmartSyncPolicyStateEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamPoliciesSmarterSmartSyncPolicyStateEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSmarterSmartSyncPolicyStateEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSmarterSmartSyncPolicyStateEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

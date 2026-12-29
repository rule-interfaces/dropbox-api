import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSmarterSmartSyncPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSmarterSmartSyncPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .smarterSmartSyncPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeSmarterSmartSyncPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSmarterSmartSyncPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSmarterSmartSyncPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smarterSmartSyncPolicyChanged = "smarter_smart_sync_policy_changed"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSmarterSmartSyncPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSmarterSmartSyncPolicyChanged.Tag

        public init() {
            self.tag = .smarterSmartSyncPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSmarterSmartSyncPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSmarterSmartSyncPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSmarterSmartSyncPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smarterSmartSyncPolicyChanged = "smarter_smart_sync_policy_changed"
    }
}

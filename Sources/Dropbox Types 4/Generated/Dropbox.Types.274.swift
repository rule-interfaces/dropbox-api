import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSmartSyncChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSmartSyncChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .smartSyncChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSmartSyncChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSmartSyncChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSmartSyncChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartSyncChangePolicy = "smart_sync_change_policy"
    }
}

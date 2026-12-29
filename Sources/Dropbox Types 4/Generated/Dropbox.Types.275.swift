import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSmartSyncNotOptOut: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSmartSyncNotOptOut.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .smartSyncNotOptOut
        }

        private init(tag: Dropbox.TeamLogEventTypeSmartSyncNotOptOut.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSmartSyncNotOptOut.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSmartSyncNotOptOut {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartSyncNotOptOut = "smart_sync_not_opt_out"
    }
}

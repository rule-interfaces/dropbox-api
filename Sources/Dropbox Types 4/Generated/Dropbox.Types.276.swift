import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSmartSyncOptOut: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSmartSyncOptOut.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .smartSyncOptOut
        }

        private init(tag: Dropbox.TeamLogEventTypeSmartSyncOptOut.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSmartSyncOptOut.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSmartSyncOptOut {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartSyncOptOut = "smart_sync_opt_out"
    }
}

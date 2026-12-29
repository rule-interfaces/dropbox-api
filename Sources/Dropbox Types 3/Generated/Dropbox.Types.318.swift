import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSmartSyncNotOptOut: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSmartSyncNotOptOut.Tag

        public init() {
            self.tag = .smartSyncNotOptOut
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSmartSyncNotOptOut.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSmartSyncNotOptOut.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSmartSyncNotOptOut {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartSyncNotOptOut = "smart_sync_not_opt_out"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSmartSyncOptOut: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSmartSyncOptOut.Tag

        public init() {
            self.tag = .smartSyncOptOut
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSmartSyncOptOut.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSmartSyncOptOut.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSmartSyncOptOut {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartSyncOptOut = "smart_sync_opt_out"
    }
}

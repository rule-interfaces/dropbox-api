import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSyncSettingNotSyncedInactive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSyncSettingNotSyncedInactive.Tag

        public init() {
            self.tag = .notSyncedInactive
        }

        private init(tag: Dropbox.FilesSyncSettingNotSyncedInactive.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSyncSettingNotSyncedInactive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSyncSettingNotSyncedInactive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notSyncedInactive = "not_synced_inactive"
    }
}

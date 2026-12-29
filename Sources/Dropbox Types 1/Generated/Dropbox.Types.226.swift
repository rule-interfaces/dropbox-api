import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSyncSettingDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSyncSettingDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.FilesSyncSettingDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSyncSettingDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSyncSettingDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSyncSettingNotSynced: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSyncSettingNotSynced.Tag

        public init() {
            self.tag = .notSynced
        }

        private init(tag: Dropbox.FilesSyncSettingNotSynced.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSyncSettingNotSynced.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSyncSettingNotSynced {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notSynced = "not_synced"
    }
}

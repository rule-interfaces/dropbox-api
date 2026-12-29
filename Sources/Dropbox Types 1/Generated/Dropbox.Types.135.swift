import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSyncSettingArgDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSyncSettingArgDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.FilesSyncSettingArgDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSyncSettingArgDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSyncSettingArgDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSyncSettingArgNotSynced: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSyncSettingArgNotSynced.Tag

        public init() {
            self.tag = .notSynced
        }

        private init(tag: Dropbox.FilesSyncSettingArgNotSynced.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSyncSettingArgNotSynced.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSyncSettingArgNotSynced {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notSynced = "not_synced"
    }
}

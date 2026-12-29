import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileRestore: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileRestore.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileRestore
        }

        private init(tag: Dropbox.TeamLogEventTypeFileRestore.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileRestore.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileRestore {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRestore = "file_restore"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileRevert: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileRevert.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileRevert
        }

        private init(tag: Dropbox.TeamLogEventTypeFileRevert.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileRevert.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileRevert {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRevert = "file_revert"
    }
}

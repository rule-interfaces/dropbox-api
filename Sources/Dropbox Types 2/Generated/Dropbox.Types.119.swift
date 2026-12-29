import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileCopy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileCopy.Tag

        public init() {
            self.tag = .fileCopy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileCopy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileCopy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileCopy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileCopy = "file_copy"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileDelete.Tag

        public init() {
            self.tag = .fileDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileDelete.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileDelete = "file_delete"
    }
}

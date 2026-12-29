import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileMove: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileMove.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileMove
        }

        private init(tag: Dropbox.TeamLogEventTypeFileMove.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileMove.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileMove {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileMove = "file_move"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFilePermanentlyDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFilePermanentlyDelete.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .filePermanentlyDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeFilePermanentlyDelete.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFilePermanentlyDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFilePermanentlyDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filePermanentlyDelete = "file_permanently_delete"
    }
}

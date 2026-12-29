import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileRequestDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileRequestDelete.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileRequestDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeFileRequestDelete.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileRequestDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileRequestDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestDelete = "file_request_delete"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileRequestReceiveFile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileRequestReceiveFile.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileRequestReceiveFile
        }

        private init(tag: Dropbox.TeamLogEventTypeFileRequestReceiveFile.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileRequestReceiveFile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileRequestReceiveFile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestReceiveFile = "file_request_receive_file"
    }
}

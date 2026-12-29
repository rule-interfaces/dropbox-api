import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileDelete.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeFileDelete.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileDelete = "file_delete"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileDownload: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileDownload.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileDownload
        }

        private init(tag: Dropbox.TeamLogEventTypeFileDownload.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileDownload.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileDownload {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileDownload = "file_download"
    }
}

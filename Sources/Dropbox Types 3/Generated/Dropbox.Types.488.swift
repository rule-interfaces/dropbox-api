import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileRequestClose: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileRequestClose.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileRequestClose
        }

        private init(tag: Dropbox.TeamLogEventTypeFileRequestClose.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileRequestClose.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileRequestClose {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestClose = "file_request_close"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileRequestCreate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileRequestCreate.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileRequestCreate
        }

        private init(tag: Dropbox.TeamLogEventTypeFileRequestCreate.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileRequestCreate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileRequestCreate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestCreate = "file_request_create"
    }
}

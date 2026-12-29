import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileRequestAutoClose: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileRequestAutoClose.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileRequestAutoClose
        }

        private init(tag: Dropbox.TeamLogEventTypeFileRequestAutoClose.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileRequestAutoClose.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileRequestAutoClose {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestAutoClose = "file_request_auto_close"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileRequestChange: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileRequestChange.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileRequestChange
        }

        private init(tag: Dropbox.TeamLogEventTypeFileRequestChange.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileRequestChange.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileRequestChange {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestChange = "file_request_change"
    }
}

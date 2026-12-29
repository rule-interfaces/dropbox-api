import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileRequestAutoClose: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileRequestAutoClose.Tag

        public init() {
            self.tag = .fileRequestAutoClose
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileRequestAutoClose.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileRequestAutoClose.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileRequestAutoClose {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestAutoClose = "file_request_auto_close"
    }
}

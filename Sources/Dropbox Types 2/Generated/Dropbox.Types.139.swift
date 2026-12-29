import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileRequestClose: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileRequestClose.Tag

        public init() {
            self.tag = .fileRequestClose
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileRequestClose.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileRequestClose.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileRequestClose {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestClose = "file_request_close"
    }
}

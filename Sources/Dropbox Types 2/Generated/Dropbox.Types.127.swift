import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileRename: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileRename.Tag

        public init() {
            self.tag = .fileRename
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileRename.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileRename.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileRename {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRename = "file_rename"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileAdd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileAdd.Tag

        public init() {
            self.tag = .fileAdd
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileAdd.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileAdd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileAdd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileAdd = "file_add"
    }
}

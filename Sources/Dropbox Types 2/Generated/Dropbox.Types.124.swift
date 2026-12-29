import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileMove: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileMove.Tag

        public init() {
            self.tag = .fileMove
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileMove.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileMove.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileMove {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileMove = "file_move"
    }
}

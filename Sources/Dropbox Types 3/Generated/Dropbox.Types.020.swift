import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgUndoNamingConvention: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgUndoNamingConvention.Tag

        public init() {
            self.tag = .undoNamingConvention
        }

        private init(tag: Dropbox.TeamLogEventTypeArgUndoNamingConvention.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgUndoNamingConvention.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgUndoNamingConvention {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case undoNamingConvention = "undo_naming_convention"
    }
}

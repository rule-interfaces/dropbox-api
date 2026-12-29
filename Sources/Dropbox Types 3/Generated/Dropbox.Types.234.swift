import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShowcasePermanentlyDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShowcasePermanentlyDeleted.Tag

        public init() {
            self.tag = .showcasePermanentlyDeleted
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShowcasePermanentlyDeleted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShowcasePermanentlyDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShowcasePermanentlyDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcasePermanentlyDeleted = "showcase_permanently_deleted"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcasePermanentlyDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcasePermanentlyDeleted.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcasePermanentlyDeleted
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcasePermanentlyDeleted.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcasePermanentlyDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcasePermanentlyDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcasePermanentlyDeleted = "showcase_permanently_deleted"
    }
}

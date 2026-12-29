import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseRenamed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseRenamed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseRenamed
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseRenamed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseRenamed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseRenamed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseRenamed = "showcase_renamed"
    }
}

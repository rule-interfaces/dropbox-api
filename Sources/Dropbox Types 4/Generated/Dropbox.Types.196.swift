import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseEdited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseEdited.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseEdited
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseEdited.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseEdited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseEdited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseEdited = "showcase_edited"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseCreated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseCreated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseCreated = "showcase_created"
    }
}

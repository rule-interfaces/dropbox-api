import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseAccessGranted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseAccessGranted.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseAccessGranted
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseAccessGranted.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseAccessGranted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseAccessGranted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseAccessGranted = "showcase_access_granted"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseFileRemoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseFileRemoved.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseFileRemoved
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseFileRemoved.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseFileRemoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseFileRemoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseFileRemoved = "showcase_file_removed"
    }
}

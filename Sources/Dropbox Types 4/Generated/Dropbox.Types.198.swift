import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseFileAdded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseFileAdded.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseFileAdded
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseFileAdded.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseFileAdded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseFileAdded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseFileAdded = "showcase_file_added"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentCopy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentCopy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentCopy
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentCopy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentCopy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentCopy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentCopy = "shared_content_copy"
    }
}

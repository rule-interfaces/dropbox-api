import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentRequestAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentRequestAccess.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentRequestAccess
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentRequestAccess.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentRequestAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentRequestAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRequestAccess = "shared_content_request_access"
    }
}

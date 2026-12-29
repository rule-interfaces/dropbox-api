import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkCreate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkCreate.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkCreate
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkCreate.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkCreate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkCreate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkCreate = "shared_link_create"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkDisable: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkDisable.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkDisable
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkDisable.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkDisable.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkDisable {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkDisable = "shared_link_disable"
    }
}

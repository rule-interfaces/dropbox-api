import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMediaHubSharedLinkCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMediaHubSharedLinkCreated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .mediaHubSharedLinkCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeMediaHubSharedLinkCreated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMediaHubSharedLinkCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMediaHubSharedLinkCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubSharedLinkCreated = "media_hub_shared_link_created"
    }
}

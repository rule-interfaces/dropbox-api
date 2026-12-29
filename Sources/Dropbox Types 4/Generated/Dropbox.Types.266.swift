import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharingChangeLinkPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharingChangeLinkPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharingChangeLinkPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSharingChangeLinkPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharingChangeLinkPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharingChangeLinkPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeLinkPolicy = "sharing_change_link_policy"
    }
}

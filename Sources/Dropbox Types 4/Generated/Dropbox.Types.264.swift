import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharingChangeLinkDefaultExpirationPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharingChangeLinkDefaultExpirationPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharingChangeLinkDefaultExpirationPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSharingChangeLinkDefaultExpirationPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharingChangeLinkDefaultExpirationPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharingChangeLinkDefaultExpirationPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeLinkDefaultExpirationPolicy = "sharing_change_link_default_expiration_policy"
    }
}

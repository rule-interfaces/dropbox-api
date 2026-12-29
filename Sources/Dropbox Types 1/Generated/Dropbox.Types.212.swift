import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudienceMembers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAudienceMembers.Tag

        public init() {
            self.tag = .members
        }

        private init(tag: Dropbox.SharingLinkAudienceMembers.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAudienceMembers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAudienceMembers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case members
    }
}

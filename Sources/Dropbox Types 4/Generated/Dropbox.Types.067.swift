import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperPublishedLinkChangePermission: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperPublishedLinkChangePermission.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperPublishedLinkChangePermission
        }

        private init(tag: Dropbox.TeamLogEventTypePaperPublishedLinkChangePermission.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperPublishedLinkChangePermission.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperPublishedLinkChangePermission {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperPublishedLinkChangePermission = "paper_published_link_change_permission"
    }
}

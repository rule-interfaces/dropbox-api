import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperPublishedLinkChangePermission: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperPublishedLinkChangePermission.Tag

        public init() {
            self.tag = .paperPublishedLinkChangePermission
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperPublishedLinkChangePermission.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperPublishedLinkChangePermission.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperPublishedLinkChangePermission {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperPublishedLinkChangePermission = "paper_published_link_change_permission"
    }
}

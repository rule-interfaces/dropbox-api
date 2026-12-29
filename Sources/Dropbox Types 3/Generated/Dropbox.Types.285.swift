import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperChangeMemberLinkPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperChangeMemberLinkPolicy.Tag

        public init() {
            self.tag = .paperChangeMemberLinkPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperChangeMemberLinkPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperChangeMemberLinkPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperChangeMemberLinkPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperChangeMemberLinkPolicy = "paper_change_member_link_policy"
    }
}

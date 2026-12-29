import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperChangeMemberPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperChangeMemberPolicy.Tag

        public init() {
            self.tag = .paperChangeMemberPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperChangeMemberPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperChangeMemberPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperChangeMemberPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperChangeMemberPolicy = "paper_change_member_policy"
    }
}

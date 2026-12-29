import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberAddExternalId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberAddExternalId.Tag

        public init() {
            self.tag = .memberAddExternalId
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberAddExternalId.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberAddExternalId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberAddExternalId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAddExternalId = "member_add_external_id"
    }
}

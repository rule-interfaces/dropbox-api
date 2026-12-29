import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberChangeExternalId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberChangeExternalId.Tag

        public init() {
            self.tag = .memberChangeExternalId
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberChangeExternalId.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberChangeExternalId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberChangeExternalId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeExternalId = "member_change_external_id"
    }
}

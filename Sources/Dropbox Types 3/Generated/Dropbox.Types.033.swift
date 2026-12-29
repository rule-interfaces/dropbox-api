import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberRemoveExternalId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberRemoveExternalId.Tag

        public init() {
            self.tag = .memberRemoveExternalId
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberRemoveExternalId.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberRemoveExternalId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberRemoveExternalId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberRemoveExternalId = "member_remove_external_id"
    }
}

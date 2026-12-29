import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberRemoveExternalId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberRemoveExternalId.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberRemoveExternalId
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberRemoveExternalId.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberRemoveExternalId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberRemoveExternalId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberRemoveExternalId = "member_remove_external_id"
    }
}

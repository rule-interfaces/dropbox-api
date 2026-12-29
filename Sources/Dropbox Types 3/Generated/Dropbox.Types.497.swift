import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupRemoveExternalId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupRemoveExternalId.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupRemoveExternalId
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupRemoveExternalId.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupRemoveExternalId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupRemoveExternalId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupRemoveExternalId = "group_remove_external_id"
    }
}

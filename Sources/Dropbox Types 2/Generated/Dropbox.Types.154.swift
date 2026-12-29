import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGroupRemoveExternalId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGroupRemoveExternalId.Tag

        public init() {
            self.tag = .groupRemoveExternalId
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGroupRemoveExternalId.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGroupRemoveExternalId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGroupRemoveExternalId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupRemoveExternalId = "group_remove_external_id"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGroupAddExternalId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGroupAddExternalId.Tag

        public init() {
            self.tag = .groupAddExternalId
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGroupAddExternalId.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGroupAddExternalId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGroupAddExternalId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupAddExternalId = "group_add_external_id"
    }
}

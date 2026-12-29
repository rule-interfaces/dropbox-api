import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectActionAddCollaborator: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectActionAddCollaborator.Tag

        public init() {
            self.tag = .protectActionAddCollaborator
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectActionAddCollaborator.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectActionAddCollaborator.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectActionAddCollaborator {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionAddCollaborator = "protect_action_add_collaborator"
    }
}

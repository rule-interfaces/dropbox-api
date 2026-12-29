import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectActionRemoveCollaborator: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectActionRemoveCollaborator.Tag

        public init() {
            self.tag = .protectActionRemoveCollaborator
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectActionRemoveCollaborator.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectActionRemoveCollaborator.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectActionRemoveCollaborator {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionRemoveCollaborator = "protect_action_remove_collaborator"
    }
}

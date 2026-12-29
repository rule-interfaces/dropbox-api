import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectActionRemoveCollaborator: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectActionRemoveCollaborator.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectActionRemoveCollaborator
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectActionRemoveCollaborator.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectActionRemoveCollaborator.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectActionRemoveCollaborator {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionRemoveCollaborator = "protect_action_remove_collaborator"
    }
}

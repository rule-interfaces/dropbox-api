import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectActionAddCollaborator: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectActionAddCollaborator.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectActionAddCollaborator
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectActionAddCollaborator.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectActionAddCollaborator.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectActionAddCollaborator {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionAddCollaborator = "protect_action_add_collaborator"
    }
}

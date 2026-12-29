import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectActionRemoveCollaboratorDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectActionRemoveCollaboratorDetails.Tag
        public var actionId: String

        public init(actionId: String) {
            self.actionId = actionId
            self.tag = .protectActionRemoveCollaboratorDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectActionRemoveCollaboratorDetails.Tag, actionId: String) {
            self.tag = tag
            self.actionId = actionId
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectActionRemoveCollaboratorDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectActionRemoveCollaboratorDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionRemoveCollaboratorDetails = "protect_action_remove_collaborator_details"
    }
}

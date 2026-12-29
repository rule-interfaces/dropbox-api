import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectActionAddCollaboratorDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectActionAddCollaboratorDetails.Tag
        public var actionId: String

        public init(actionId: String) {
            self.actionId = actionId
            self.tag = .protectActionAddCollaboratorDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectActionAddCollaboratorDetails.Tag, actionId: String) {
            self.tag = tag
            self.actionId = actionId
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectActionAddCollaboratorDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectActionAddCollaboratorDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionAddCollaboratorDetails = "protect_action_add_collaborator_details"
    }
}

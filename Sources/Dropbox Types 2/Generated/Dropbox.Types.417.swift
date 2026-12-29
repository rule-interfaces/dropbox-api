import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectActionRemoveLinkDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectActionRemoveLinkDetails.Tag
        public var actionId: String

        public init(actionId: String) {
            self.actionId = actionId
            self.tag = .protectActionRemoveLinkDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectActionRemoveLinkDetails.Tag, actionId: String) {
            self.tag = tag
            self.actionId = actionId
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectActionRemoveLinkDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectActionRemoveLinkDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionRemoveLinkDetails = "protect_action_remove_link_details"
    }
}

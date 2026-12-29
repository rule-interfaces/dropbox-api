import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectActionRemoveDomainsDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectActionRemoveDomainsDetails.Tag
        public var actionId: String

        public init(actionId: String) {
            self.actionId = actionId
            self.tag = .protectActionRemoveDomainsDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectActionRemoveDomainsDetails.Tag, actionId: String) {
            self.tag = tag
            self.actionId = actionId
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectActionRemoveDomainsDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectActionRemoveDomainsDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionRemoveDomainsDetails = "protect_action_remove_domains_details"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectActionStopSharingDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectActionStopSharingDetails.Tag
        public var actionId: String

        public init(actionId: String) {
            self.actionId = actionId
            self.tag = .protectActionStopSharingDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectActionStopSharingDetails.Tag, actionId: String) {
            self.tag = tag
            self.actionId = actionId
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectActionStopSharingDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectActionStopSharingDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionStopSharingDetails = "protect_action_stop_sharing_details"
    }
}

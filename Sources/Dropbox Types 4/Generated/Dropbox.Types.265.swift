import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharingChangeLinkEnforcePasswordPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharingChangeLinkEnforcePasswordPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharingChangeLinkEnforcePasswordPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSharingChangeLinkEnforcePasswordPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharingChangeLinkEnforcePasswordPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharingChangeLinkEnforcePasswordPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeLinkEnforcePasswordPolicy = "sharing_change_link_enforce_password_policy"
    }
}

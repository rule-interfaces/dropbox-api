import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharingChangeLinkEnforcePasswordPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharingChangeLinkEnforcePasswordPolicy.Tag

        public init() {
            self.tag = .sharingChangeLinkEnforcePasswordPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharingChangeLinkEnforcePasswordPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharingChangeLinkEnforcePasswordPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharingChangeLinkEnforcePasswordPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeLinkEnforcePasswordPolicy = "sharing_change_link_enforce_password_policy"
    }
}

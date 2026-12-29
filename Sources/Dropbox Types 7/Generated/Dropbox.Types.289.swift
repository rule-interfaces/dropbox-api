import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkDefaultPermissionsPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkDefaultPermissionsPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogSharedLinkDefaultPermissionsPolicy
        public var previousValue: Dropbox.TeamLogSharedLinkDefaultPermissionsPolicy

        public init(newValue: Dropbox.TeamLogSharedLinkDefaultPermissionsPolicy, previousValue: Dropbox.TeamLogSharedLinkDefaultPermissionsPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharedLinkDefaultPermissionsPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedLinkDefaultPermissionsPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogSharedLinkDefaultPermissionsPolicy,
            previousValue: Dropbox.TeamLogSharedLinkDefaultPermissionsPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkDefaultPermissionsPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkDefaultPermissionsPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkDefaultPermissionsPolicyChangedDetails = "shared_link_default_permissions_policy_changed_details"
    }
}

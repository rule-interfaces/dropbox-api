import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFolderLinkRestrictionPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFolderLinkRestrictionPolicyChanged.Tag

        public init() {
            self.tag = .folderLinkRestrictionPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFolderLinkRestrictionPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFolderLinkRestrictionPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFolderLinkRestrictionPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderLinkRestrictionPolicyChanged = "folder_link_restriction_policy_changed"
    }
}

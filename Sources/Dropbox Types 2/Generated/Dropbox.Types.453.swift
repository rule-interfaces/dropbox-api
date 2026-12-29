import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsNoteAclInviteOnlyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsNoteAclInviteOnlyDetails.Tag

        public init() {
            self.tag = .noteAclInviteOnlyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsNoteAclInviteOnlyDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsNoteAclInviteOnlyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsNoteAclInviteOnlyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noteAclInviteOnlyDetails = "note_acl_invite_only_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsNoteAclLinkDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsNoteAclLinkDetails.Tag

        public init() {
            self.tag = .noteAclLinkDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsNoteAclLinkDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsNoteAclLinkDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsNoteAclLinkDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noteAclLinkDetails = "note_acl_link_details"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectTrustedCollaboratorsListDeletedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListDeletedDetails.Tag
        public var name: String
        public var trustedCollaboratorsListId: String
        public var appsRemoved: [String]?
        public var domainsRemoved: [String]?
        public var emailsRemoved: [String]?

        public init(name: String, trustedCollaboratorsListId: String, appsRemoved: [String]? = nil, domainsRemoved: [String]? = nil, emailsRemoved: [String]? = nil) {
            self.name = name
            self.trustedCollaboratorsListId = trustedCollaboratorsListId
            self.appsRemoved = appsRemoved
            self.domainsRemoved = domainsRemoved
            self.emailsRemoved = emailsRemoved
            self.tag = .protectTrustedCollaboratorsListDeletedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListDeletedDetails.Tag,
            name: String,
            trustedCollaboratorsListId: String,
            appsRemoved: [String]?,
            domainsRemoved: [String]?,
            emailsRemoved: [String]?
        ) {
            self.tag = tag
            self.name = name
            self.trustedCollaboratorsListId = trustedCollaboratorsListId
            self.appsRemoved = appsRemoved
            self.domainsRemoved = domainsRemoved
            self.emailsRemoved = emailsRemoved
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListDeletedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListDeletedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectTrustedCollaboratorsListDeletedDetails = "protect_trusted_collaborators_list_deleted_details"
    }
}

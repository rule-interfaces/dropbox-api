public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamMemberProfile: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var emailVerified: Bool
        public var membershipType: Dropbox.TeamTeamMembershipType
        public var name: Dropbox.UsersName
        public var status: Dropbox.TeamTeamMemberStatus
        public var teamMemberId: String
        public var groups: [String]
        public var memberFolderId: String
        public var rootFolderId: String
        public var accountId: String?
        public var externalId: String?
        public var invitedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isDirectoryRestricted: Bool?
        public var joinedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var persistentId: String?
        public var profilePhotoUrl: String?
        public var secondaryEmails: [Dropbox.SecondaryEmailsSecondaryEmail]?
        public var suspendedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            email: String,
            emailVerified: Bool,
            membershipType: Dropbox.TeamTeamMembershipType,
            name: Dropbox.UsersName,
            status: Dropbox.TeamTeamMemberStatus,
            teamMemberId: String,
            groups: [String],
            memberFolderId: String,
            rootFolderId: String,
            accountId: String? = nil,
            externalId: String? = nil,
            invitedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isDirectoryRestricted: Bool? = nil,
            joinedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            persistentId: String? = nil,
            profilePhotoUrl: String? = nil,
            secondaryEmails: [Dropbox.SecondaryEmailsSecondaryEmail]? = nil,
            suspendedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.email = email
            self.emailVerified = emailVerified
            self.membershipType = membershipType
            self.name = name
            self.status = status
            self.teamMemberId = teamMemberId
            self.groups = groups
            self.memberFolderId = memberFolderId
            self.rootFolderId = rootFolderId
            self.accountId = accountId
            self.externalId = externalId
            self.invitedOn = invitedOn
            self.isDirectoryRestricted = isDirectoryRestricted
            self.joinedOn = joinedOn
            self.persistentId = persistentId
            self.profilePhotoUrl = profilePhotoUrl
            self.secondaryEmails = secondaryEmails
            self.suspendedOn = suspendedOn
        }
    }
}

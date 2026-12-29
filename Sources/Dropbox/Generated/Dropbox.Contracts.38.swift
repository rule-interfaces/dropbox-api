public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team.Members {
    public struct SecondaryEmails: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team.Members {
    public var secondaryEmails: Dropbox.Path.Team.Members.SecondaryEmails { .init(contract: contract) }
}

extension Dropbox.Path.Team.Members.SecondaryEmails {
    public func add(newSecondaryEmails: [Dropbox.TeamUserSecondaryEmailsArg]) async throws(Dropbox.Failure) -> Dropbox.TeamAddSecondaryEmailsResult {
        try await self.contract.team.members.secondaryEmails.add(DropboxContracts2.Team.Members.SecondaryEmails.Request.Add(newSecondaryEmails: newSecondaryEmails)).body
    }

    public func delete(emailsToDelete: [Dropbox.TeamUserSecondaryEmailsArg]) async throws(Dropbox.Failure) -> Dropbox.TeamDeleteSecondaryEmailsResult {
        try await self.contract.team.members.secondaryEmails.delete(DropboxContracts2.Team.Members.SecondaryEmails.Request.Delete(emailsToDelete: emailsToDelete)).body
    }

    public func resendVerificationEmails(emailsToResend: [Dropbox.TeamUserSecondaryEmailsArg]) async throws(Dropbox.Failure) -> Dropbox.TeamResendVerificationEmailResult {
        try await self.contract.team.members.secondaryEmails.resendVerificationEmails(
            DropboxContracts2.Team.Members.SecondaryEmails.Request.ResendVerificationEmails(emailsToResend: emailsToResend)
        ).body
    }

    public func addReply(
        newSecondaryEmails: [Dropbox.TeamUserSecondaryEmailsArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.SecondaryEmails.Reply.AddHeaders, Dropbox.TeamAddSecondaryEmailsResult> {
        try await self.contract.team.members.secondaryEmails.add(DropboxContracts2.Team.Members.SecondaryEmails.Request.Add(newSecondaryEmails: newSecondaryEmails))
    }

    public func deleteReply(
        emailsToDelete: [Dropbox.TeamUserSecondaryEmailsArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.SecondaryEmails.Reply.DeleteHeaders, Dropbox.TeamDeleteSecondaryEmailsResult> {
        try await self.contract.team.members.secondaryEmails.delete(DropboxContracts2.Team.Members.SecondaryEmails.Request.Delete(emailsToDelete: emailsToDelete))
    }

    public func resendVerificationEmailsReply(
        emailsToResend: [Dropbox.TeamUserSecondaryEmailsArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.SecondaryEmails.Reply.ResendVerificationEmailsHeaders, Dropbox.TeamResendVerificationEmailResult> {
        try await self.contract.team.members.secondaryEmails.resendVerificationEmails(DropboxContracts2.Team.Members.SecondaryEmails.Request.ResendVerificationEmails(emailsToResend: emailsToResend))
    }
}

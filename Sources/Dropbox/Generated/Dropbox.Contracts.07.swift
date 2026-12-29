public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path {
    public struct Contacts: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var contacts: Dropbox.Path.Contacts { .init(contract: contract) }
}

extension Dropbox.Path.Contacts {
    public func deleteManualContacts() async throws(Dropbox.Failure) { _ = try await self.contract.contacts.deleteManualContacts() }

    public func deleteManualContactsBatch(emailAddresses: [String], jsonBody: Dropbox.GoogleApiHttpBody? = nil) async throws(Dropbox.Failure) {
        _ = try await self.contract.contacts.deleteManualContactsBatch(DropboxContracts1.Contacts.Request.DeleteManualContactsBatch(emailAddresses: emailAddresses, jsonBody: jsonBody))
    }

    public func deleteManualContactsReply() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Contacts.Reply.DeleteManualContactsHeaders, HTTP.Reply.Nothing> {
        try await self.contract.contacts.deleteManualContacts()
    }

    public func deleteManualContactsBatchReply(
        emailAddresses: [String],
        jsonBody: Dropbox.GoogleApiHttpBody? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Contacts.Reply.DeleteManualContactsBatchHeaders, HTTP.Reply.Nothing> {
        try await self.contract.contacts.deleteManualContactsBatch(DropboxContracts1.Contacts.Request.DeleteManualContactsBatch(emailAddresses: emailAddresses, jsonBody: jsonBody))
    }
}

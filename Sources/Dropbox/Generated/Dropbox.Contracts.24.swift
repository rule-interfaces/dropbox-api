public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_5
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Paper.Docs {
    public struct Users: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Paper.Docs {
    public var users: Dropbox.Path.Paper.Docs.Users { .init(contract: contract) }
}

extension Dropbox.Path.Paper.Docs.Users {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func add(docId: String, members: [Dropbox.PaperAddMember], customMessage: String? = nil, quiet: Bool? = nil) async throws(Dropbox.Failure) -> [Dropbox.PaperAddPaperDocUserMemberResult] {
        try await self.contract.paper.docs.users.add(DropboxContracts1.Paper.Docs.Users.Request.Add(docId: docId, members: members, customMessage: customMessage, quiet: quiet)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(docId: String, filterBy: Dropbox.PaperUserOnPaperDocFilter? = nil, limit: Int32? = nil) async throws(Dropbox.Failure) -> Dropbox.PaperListUsersOnPaperDocResponse {
        try await self.contract.paper.docs.users.list(DropboxContracts1.Paper.Docs.Users.Request.List(docId: docId, filterBy: filterBy, limit: limit)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listContinue(docId: String, cursor: String) async throws(Dropbox.Failure) -> Dropbox.PaperListUsersOnPaperDocResponse {
        try await self.contract.paper.docs.users.listContinue(DropboxContracts1.Paper.Docs.Users.Request.ListContinue(docId: docId, cursor: cursor)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func remove(docId: String, member: Dropbox.SharingMemberSelectorRequest) async throws(Dropbox.Failure) {
        _ = try await self.contract.paper.docs.users.remove(DropboxContracts1.Paper.Docs.Users.Request.Remove(docId: docId, member: member))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func addReply(
        docId: String,
        members: [Dropbox.PaperAddMember],
        customMessage: String? = nil,
        quiet: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Users.Reply.AddHeaders, [Dropbox.PaperAddPaperDocUserMemberResult]> {
        try await self.contract.paper.docs.users.add(DropboxContracts1.Paper.Docs.Users.Request.Add(docId: docId, members: members, customMessage: customMessage, quiet: quiet))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listReply(
        docId: String,
        filterBy: Dropbox.PaperUserOnPaperDocFilter? = nil,
        limit: Int32? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Users.Reply.ListHeaders, Dropbox.PaperListUsersOnPaperDocResponse> {
        try await self.contract.paper.docs.users.list(DropboxContracts1.Paper.Docs.Users.Request.List(docId: docId, filterBy: filterBy, limit: limit))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listContinueReply(
        docId: String,
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Users.Reply.ListContinueHeaders, Dropbox.PaperListUsersOnPaperDocResponse> {
        try await self.contract.paper.docs.users.listContinue(DropboxContracts1.Paper.Docs.Users.Request.ListContinue(docId: docId, cursor: cursor))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func removeReply(
        docId: String,
        member: Dropbox.SharingMemberSelectorRequest
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.Users.Reply.RemoveHeaders, HTTP.Reply.Nothing> {
        try await self.contract.paper.docs.users.remove(DropboxContracts1.Paper.Docs.Users.Request.Remove(docId: docId, member: member))
    }
}

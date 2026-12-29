public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_7
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Paper.Docs {
    public struct FolderUsers: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Paper.Docs {
    public var folderUsers: Dropbox.Path.Paper.Docs.FolderUsers { .init(contract: contract) }
}

extension Dropbox.Path.Paper.Docs.FolderUsers {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(docId: String, limit: Int32? = nil) async throws(Dropbox.Failure) -> Dropbox.PaperListUsersOnFolderResponse {
        try await self.contract.paper.docs.folderUsers.list(DropboxContracts1.Paper.Docs.FolderUsers.Request.List(docId: docId, limit: limit)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listContinue(docId: String, cursor: String) async throws(Dropbox.Failure) -> Dropbox.PaperListUsersOnFolderResponse {
        try await self.contract.paper.docs.folderUsers.listContinue(DropboxContracts1.Paper.Docs.FolderUsers.Request.ListContinue(docId: docId, cursor: cursor)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listReply(
        docId: String,
        limit: Int32? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.FolderUsers.Reply.ListHeaders, Dropbox.PaperListUsersOnFolderResponse> {
        try await self.contract.paper.docs.folderUsers.list(DropboxContracts1.Paper.Docs.FolderUsers.Request.List(docId: docId, limit: limit))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listContinueReply(
        docId: String,
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Docs.FolderUsers.Reply.ListContinueHeaders, Dropbox.PaperListUsersOnFolderResponse> {
        try await self.contract.paper.docs.folderUsers.listContinue(DropboxContracts1.Paper.Docs.FolderUsers.Request.ListContinue(docId: docId, cursor: cursor))
    }
}

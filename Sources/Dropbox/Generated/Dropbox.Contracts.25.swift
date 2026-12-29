public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Paper {
    public struct Folders: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Paper {
    public var folders: Dropbox.Path.Paper.Folders { .init(contract: contract) }
}

extension Dropbox.Path.Paper.Folders {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(name: String, isTeamFolder: Bool? = nil, parentFolderId: String? = nil) async throws(Dropbox.Failure) -> Dropbox.PaperPaperFolderCreateResult {
        try await self.contract.paper.folders.create(DropboxContracts1.Paper.Folders.Request.Create(name: name, isTeamFolder: isTeamFolder, parentFolderId: parentFolderId)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createReply(
        name: String,
        isTeamFolder: Bool? = nil,
        parentFolderId: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Paper.Folders.Reply.CreateHeaders, Dropbox.PaperPaperFolderCreateResult> {
        try await self.contract.paper.folders.create(DropboxContracts1.Paper.Folders.Request.Create(name: name, isTeamFolder: isTeamFolder, parentFolderId: parentFolderId))
    }
}

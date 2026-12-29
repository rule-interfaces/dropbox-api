public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Files {
    public struct CopyReference: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Files {
    public var copyReference: Dropbox.Path.Files.CopyReference { .init(contract: contract) }
}

extension Dropbox.Path.Files.CopyReference {
    public func get(path: String) async throws(Dropbox.Failure) -> Dropbox.FilesGetCopyReferenceResult {
        try await self.contract.files.copyReference.get(DropboxContracts1.Files.CopyReference.Request.Get(path: path)).body
    }

    public func save(copyReference: String, path: String) async throws(Dropbox.Failure) -> Dropbox.FilesSaveCopyReferenceResult {
        try await self.contract.files.copyReference.save(DropboxContracts1.Files.CopyReference.Request.Save(copyReference: copyReference, path: path)).body
    }

    public func getReply(path: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.CopyReference.Reply.GetHeaders, Dropbox.FilesGetCopyReferenceResult> {
        try await self.contract.files.copyReference.get(DropboxContracts1.Files.CopyReference.Request.Get(path: path))
    }

    public func saveReply(
        copyReference: String,
        path: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.CopyReference.Reply.SaveHeaders, Dropbox.FilesSaveCopyReferenceResult> {
        try await self.contract.files.copyReference.save(DropboxContracts1.Files.CopyReference.Request.Save(copyReference: copyReference, path: path))
    }
}

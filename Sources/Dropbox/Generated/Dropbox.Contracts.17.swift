public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Files {
    public struct Tags: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Files {
    public var tags: Dropbox.Path.Files.Tags { .init(contract: contract) }
}

extension Dropbox.Path.Files.Tags {
    public func add(path: String, tagText: String) async throws(Dropbox.Failure) { _ = try await self.contract.files.tags.add(DropboxContracts1.Files.Tags.Request.Add(path: path, tagText: tagText)) }

    public func get(paths: [String]) async throws(Dropbox.Failure) -> Dropbox.FileTaggingGetTagsResult {
        try await self.contract.files.tags.get(DropboxContracts1.Files.Tags.Request.Get(paths: paths)).body
    }

    public func remove(path: String, tagText: String) async throws(Dropbox.Failure) {
        _ = try await self.contract.files.tags.remove(DropboxContracts1.Files.Tags.Request.Remove(path: path, tagText: tagText))
    }

    public func addReply(path: String, tagText: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Tags.Reply.AddHeaders, HTTP.Reply.Nothing> {
        try await self.contract.files.tags.add(DropboxContracts1.Files.Tags.Request.Add(path: path, tagText: tagText))
    }

    public func getReply(paths: [String]) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Tags.Reply.GetHeaders, Dropbox.FileTaggingGetTagsResult> {
        try await self.contract.files.tags.get(DropboxContracts1.Files.Tags.Request.Get(paths: paths))
    }

    public func removeReply(path: String, tagText: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Tags.Reply.RemoveHeaders, HTTP.Reply.Nothing> {
        try await self.contract.files.tags.remove(DropboxContracts1.Files.Tags.Request.Remove(path: path, tagText: tagText))
    }
}

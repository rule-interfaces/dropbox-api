public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_5
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Files {
    public struct Properties: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Files {
    public var properties: Dropbox.Path.Files.Properties { .init(contract: contract) }
}

extension Dropbox.Path.Files.Properties {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func add(path: String, propertyGroups: [Dropbox.FilePropertiesPropertyGroup]) async throws(Dropbox.Failure) {
        _ = try await self.contract.files.properties.add(DropboxContracts1.Files.Properties.Request.Add(path: path, propertyGroups: propertyGroups))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func overwrite(path: String, propertyGroups: [Dropbox.FilePropertiesPropertyGroup]) async throws(Dropbox.Failure) {
        _ = try await self.contract.files.properties.overwrite(DropboxContracts1.Files.Properties.Request.Overwrite(path: path, propertyGroups: propertyGroups))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(path: String, updatePropertyGroups: [Dropbox.FilePropertiesPropertyGroupUpdate]) async throws(Dropbox.Failure) {
        _ = try await self.contract.files.properties.update(DropboxContracts1.Files.Properties.Request.Update(path: path, updatePropertyGroups: updatePropertyGroups))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func addReply(
        path: String,
        propertyGroups: [Dropbox.FilePropertiesPropertyGroup]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Properties.Reply.AddHeaders, HTTP.Reply.Nothing> {
        try await self.contract.files.properties.add(DropboxContracts1.Files.Properties.Request.Add(path: path, propertyGroups: propertyGroups))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func overwriteReply(
        path: String,
        propertyGroups: [Dropbox.FilePropertiesPropertyGroup]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Properties.Reply.OverwriteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.files.properties.overwrite(DropboxContracts1.Files.Properties.Request.Overwrite(path: path, propertyGroups: propertyGroups))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func updateReply(
        path: String,
        updatePropertyGroups: [Dropbox.FilePropertiesPropertyGroupUpdate]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Properties.Reply.UpdateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.files.properties.update(DropboxContracts1.Files.Properties.Request.Update(path: path, updatePropertyGroups: updatePropertyGroups))
    }
}

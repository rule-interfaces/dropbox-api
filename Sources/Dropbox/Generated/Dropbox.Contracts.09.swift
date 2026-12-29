public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_5
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.FileProperties {
    public struct Properties: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.FileProperties {
    public var properties: Dropbox.Path.FileProperties.Properties { .init(contract: contract) }
}

extension Dropbox.Path.FileProperties.Properties {
    public func add(path: String, propertyGroups: [Dropbox.FilePropertiesPropertyGroup]) async throws(Dropbox.Failure) {
        _ = try await self.contract.fileProperties.properties.add(DropboxContracts1.FileProperties.Properties.Request.Add(path: path, propertyGroups: propertyGroups))
    }

    public func overwrite(path: String, propertyGroups: [Dropbox.FilePropertiesPropertyGroup]) async throws(Dropbox.Failure) {
        _ = try await self.contract.fileProperties.properties.overwrite(DropboxContracts1.FileProperties.Properties.Request.Overwrite(path: path, propertyGroups: propertyGroups))
    }

    public func remove(path: String, propertyTemplateIds: [String]) async throws(Dropbox.Failure) {
        _ = try await self.contract.fileProperties.properties.remove(DropboxContracts1.FileProperties.Properties.Request.Remove(path: path, propertyTemplateIds: propertyTemplateIds))
    }

    public func search(
        queries: [Dropbox.FilePropertiesPropertiesSearchQuery],
        templateFilter: Dropbox.FilePropertiesTemplateFilter? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilePropertiesPropertiesSearchResult {
        try await self.contract.fileProperties.properties.search(DropboxContracts1.FileProperties.Properties.Request.Search(queries: queries, templateFilter: templateFilter)).body
    }

    public func searchContinue(cursor: String) async throws(Dropbox.Failure) -> Dropbox.FilePropertiesPropertiesSearchResult {
        try await self.contract.fileProperties.properties.searchContinue(DropboxContracts1.FileProperties.Properties.Request.SearchContinue(cursor: cursor)).body
    }

    public func update(path: String, updatePropertyGroups: [Dropbox.FilePropertiesPropertyGroupUpdate]) async throws(Dropbox.Failure) {
        _ = try await self.contract.fileProperties.properties.update(DropboxContracts1.FileProperties.Properties.Request.Update(path: path, updatePropertyGroups: updatePropertyGroups))
    }

    public func addReply(
        path: String,
        propertyGroups: [Dropbox.FilePropertiesPropertyGroup]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Properties.Reply.AddHeaders, HTTP.Reply.Nothing> {
        try await self.contract.fileProperties.properties.add(DropboxContracts1.FileProperties.Properties.Request.Add(path: path, propertyGroups: propertyGroups))
    }

    public func overwriteReply(
        path: String,
        propertyGroups: [Dropbox.FilePropertiesPropertyGroup]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Properties.Reply.OverwriteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.fileProperties.properties.overwrite(DropboxContracts1.FileProperties.Properties.Request.Overwrite(path: path, propertyGroups: propertyGroups))
    }

    public func removeReply(
        path: String,
        propertyTemplateIds: [String]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Properties.Reply.RemoveHeaders, HTTP.Reply.Nothing> {
        try await self.contract.fileProperties.properties.remove(DropboxContracts1.FileProperties.Properties.Request.Remove(path: path, propertyTemplateIds: propertyTemplateIds))
    }

    public func searchReply(
        queries: [Dropbox.FilePropertiesPropertiesSearchQuery],
        templateFilter: Dropbox.FilePropertiesTemplateFilter? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Properties.Reply.SearchHeaders, Dropbox.FilePropertiesPropertiesSearchResult> {
        try await self.contract.fileProperties.properties.search(DropboxContracts1.FileProperties.Properties.Request.Search(queries: queries, templateFilter: templateFilter))
    }

    public func searchContinueReply(
        cursor: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Properties.Reply.SearchContinueHeaders, Dropbox.FilePropertiesPropertiesSearchResult> {
        try await self.contract.fileProperties.properties.searchContinue(DropboxContracts1.FileProperties.Properties.Request.SearchContinue(cursor: cursor))
    }

    public func updateReply(
        path: String,
        updatePropertyGroups: [Dropbox.FilePropertiesPropertyGroupUpdate]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Properties.Reply.UpdateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.fileProperties.properties.update(DropboxContracts1.FileProperties.Properties.Request.Update(path: path, updatePropertyGroups: updatePropertyGroups))
    }
}

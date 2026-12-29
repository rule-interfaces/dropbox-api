public import Byte
public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Files {
    public struct Alpha: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Files {
    public var alpha: Dropbox.Path.Files.Alpha { .init(contract: contract) }
}

extension Dropbox.Path.Files.Alpha {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getMetadata(
        path: String,
        includeDeleted: Bool? = nil,
        includeHasExplicitSharedMembers: Bool? = nil,
        includeMediaInfo: Bool? = nil,
        includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome? = nil,
        includePropertyTemplates: [String]? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilesMetadata {
        try await self.contract.files.alpha.getMetadata(
            DropboxContracts1.Files.Alpha.Request.GetMetadata(
                path: path,
                includeDeleted: includeDeleted,
                includeHasExplicitSharedMembers: includeHasExplicitSharedMembers,
                includeMediaInfo: includeMediaInfo,
                includePropertyGroups: includePropertyGroups,
                includePropertyTemplates: includePropertyTemplates
            )
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func upload(_ headers: DropboxContracts1.Files.Alpha.Request.UploadHeaders, _ request: [Byte]) async throws(Dropbox.Failure) -> Dropbox.FilesFileMetadata {
        try await self.contract.files.alpha.upload(headers, request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getMetadataReply(
        path: String,
        includeDeleted: Bool? = nil,
        includeHasExplicitSharedMembers: Bool? = nil,
        includeMediaInfo: Bool? = nil,
        includePropertyGroups: Dropbox.FilePropertiesTemplateFilterBaseFilterSome? = nil,
        includePropertyTemplates: [String]? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Alpha.Reply.GetMetadataHeaders, Dropbox.FilesMetadata> {
        try await self.contract.files.alpha.getMetadata(
            DropboxContracts1.Files.Alpha.Request.GetMetadata(
                path: path,
                includeDeleted: includeDeleted,
                includeHasExplicitSharedMembers: includeHasExplicitSharedMembers,
                includeMediaInfo: includeMediaInfo,
                includePropertyGroups: includePropertyGroups,
                includePropertyTemplates: includePropertyTemplates
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func uploadReply(
        _ headers: DropboxContracts1.Files.Alpha.Request.UploadHeaders,
        _ request: [Byte]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Files.Alpha.Reply.UploadHeaders, Dropbox.FilesFileMetadata> {
        try await self.contract.files.alpha.upload(headers, request)
    }
}

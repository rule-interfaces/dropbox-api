public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.FileProperties {
    public struct Templates: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.FileProperties {
    public var templates: Dropbox.Path.FileProperties.Templates { .init(contract: contract) }
}

extension Dropbox.Path.FileProperties.Templates {
    public func addForTeam(description: String, fields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest], name: String) async throws(Dropbox.Failure) -> Dropbox.FilePropertiesAddTemplateResult {
        try await self.contract.fileProperties.templates.addForTeam(DropboxContracts1.FileProperties.Templates.Request.AddForTeam(description: description, fields: fields, name: name)).body
    }

    public func addForUser(description: String, fields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest], name: String) async throws(Dropbox.Failure) -> Dropbox.FilePropertiesAddTemplateResult {
        try await self.contract.fileProperties.templates.addForUser(DropboxContracts1.FileProperties.Templates.Request.AddForUser(description: description, fields: fields, name: name)).body
    }

    public func getForTeam(templateId: String) async throws(Dropbox.Failure) -> Dropbox.FilePropertiesGetTemplateResult {
        try await self.contract.fileProperties.templates.getForTeam(DropboxContracts1.FileProperties.Templates.Request.GetForTeam(templateId: templateId)).body
    }

    public func getForUser(templateId: String) async throws(Dropbox.Failure) -> Dropbox.FilePropertiesGetTemplateResult {
        try await self.contract.fileProperties.templates.getForUser(DropboxContracts1.FileProperties.Templates.Request.GetForUser(templateId: templateId)).body
    }

    public func listForTeam() async throws(Dropbox.Failure) -> Dropbox.FilePropertiesListTemplateResult { try await self.contract.fileProperties.templates.listForTeam().body }

    public func listForUser() async throws(Dropbox.Failure) -> Dropbox.FilePropertiesListTemplateResult { try await self.contract.fileProperties.templates.listForUser().body }

    public func removeForTeam(templateId: String) async throws(Dropbox.Failure) {
        _ = try await self.contract.fileProperties.templates.removeForTeam(DropboxContracts1.FileProperties.Templates.Request.RemoveForTeam(templateId: templateId))
    }

    public func removeForUser(templateId: String) async throws(Dropbox.Failure) {
        _ = try await self.contract.fileProperties.templates.removeForUser(DropboxContracts1.FileProperties.Templates.Request.RemoveForUser(templateId: templateId))
    }

    public func updateForTeam(
        templateId: String,
        addFields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest]? = nil,
        description: String? = nil,
        name: String? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilePropertiesUpdateTemplateResult {
        try await self.contract.fileProperties.templates.updateForTeam(
            DropboxContracts1.FileProperties.Templates.Request.UpdateForTeam(templateId: templateId, addFields: addFields, description: description, name: name)
        ).body
    }

    public func updateForUser(
        templateId: String,
        addFields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest]? = nil,
        description: String? = nil,
        name: String? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.FilePropertiesUpdateTemplateResult {
        try await self.contract.fileProperties.templates.updateForUser(
            DropboxContracts1.FileProperties.Templates.Request.UpdateForUser(templateId: templateId, addFields: addFields, description: description, name: name)
        ).body
    }

    public func addForTeamReply(
        description: String,
        fields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest],
        name: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.AddForTeamHeaders, Dropbox.FilePropertiesAddTemplateResult> {
        try await self.contract.fileProperties.templates.addForTeam(DropboxContracts1.FileProperties.Templates.Request.AddForTeam(description: description, fields: fields, name: name))
    }

    public func addForUserReply(
        description: String,
        fields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest],
        name: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.AddForUserHeaders, Dropbox.FilePropertiesAddTemplateResult> {
        try await self.contract.fileProperties.templates.addForUser(DropboxContracts1.FileProperties.Templates.Request.AddForUser(description: description, fields: fields, name: name))
    }

    public func getForTeamReply(
        templateId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.GetForTeamHeaders, Dropbox.FilePropertiesGetTemplateResult> {
        try await self.contract.fileProperties.templates.getForTeam(DropboxContracts1.FileProperties.Templates.Request.GetForTeam(templateId: templateId))
    }

    public func getForUserReply(
        templateId: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.GetForUserHeaders, Dropbox.FilePropertiesGetTemplateResult> {
        try await self.contract.fileProperties.templates.getForUser(DropboxContracts1.FileProperties.Templates.Request.GetForUser(templateId: templateId))
    }

    public func listForTeamReply() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.ListForTeamHeaders, Dropbox.FilePropertiesListTemplateResult> {
        try await self.contract.fileProperties.templates.listForTeam()
    }

    public func listForUserReply() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.ListForUserHeaders, Dropbox.FilePropertiesListTemplateResult> {
        try await self.contract.fileProperties.templates.listForUser()
    }

    public func removeForTeamReply(templateId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.RemoveForTeamHeaders, HTTP.Reply.Nothing> {
        try await self.contract.fileProperties.templates.removeForTeam(DropboxContracts1.FileProperties.Templates.Request.RemoveForTeam(templateId: templateId))
    }

    public func removeForUserReply(templateId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.RemoveForUserHeaders, HTTP.Reply.Nothing> {
        try await self.contract.fileProperties.templates.removeForUser(DropboxContracts1.FileProperties.Templates.Request.RemoveForUser(templateId: templateId))
    }

    public func updateForTeamReply(
        templateId: String,
        addFields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest]? = nil,
        description: String? = nil,
        name: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.UpdateForTeamHeaders, Dropbox.FilePropertiesUpdateTemplateResult> {
        try await self.contract.fileProperties.templates.updateForTeam(
            DropboxContracts1.FileProperties.Templates.Request.UpdateForTeam(templateId: templateId, addFields: addFields, description: description, name: name)
        )
    }

    public func updateForUserReply(
        templateId: String,
        addFields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest]? = nil,
        description: String? = nil,
        name: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.FileProperties.Templates.Reply.UpdateForUserHeaders, Dropbox.FilePropertiesUpdateTemplateResult> {
        try await self.contract.fileProperties.templates.updateForUser(
            DropboxContracts1.FileProperties.Templates.Request.UpdateForUser(templateId: templateId, addFields: addFields, description: description, name: name)
        )
    }
}

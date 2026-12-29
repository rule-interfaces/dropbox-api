public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team.Properties {
    public struct Template: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team.Properties {
    public var template: Dropbox.Path.Team.Properties.Template { .init(contract: contract) }
}

extension Dropbox.Path.Team.Properties.Template {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func add(description: String, fields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest], name: String) async throws(Dropbox.Failure) -> Dropbox.FilePropertiesAddTemplateResult {
        try await self.contract.team.properties.template.add(DropboxContracts2.Team.Properties.Template.Request.Add(description: description, fields: fields, name: name)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(templateId: String) async throws(Dropbox.Failure) -> Dropbox.FilePropertiesGetTemplateResult {
        try await self.contract.team.properties.template.get(DropboxContracts2.Team.Properties.Template.Request.Get(templateId: templateId)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func addReply(
        description: String,
        fields: [Dropbox.FilePropertiesPropertyFieldTemplateRequest],
        name: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Properties.Template.Reply.AddHeaders, Dropbox.FilePropertiesAddTemplateResult> {
        try await self.contract.team.properties.template.add(DropboxContracts2.Team.Properties.Template.Request.Add(description: description, fields: fields, name: name))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getReply(templateId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Properties.Template.Reply.GetHeaders, Dropbox.FilePropertiesGetTemplateResult> {
        try await self.contract.team.properties.template.get(DropboxContracts2.Team.Properties.Template.Request.Get(templateId: templateId))
    }
}

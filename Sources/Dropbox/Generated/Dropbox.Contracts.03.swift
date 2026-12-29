public import Byte
public import Dropbox_Contracts_1
public import Dropbox_Types
public import Dropbox_Types_1
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Dropbox.Path {
    public struct Account: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var account: Dropbox.Path.Account { .init(contract: contract) }
}

extension Dropbox.Path.Account {
    public func deleteProfilePhoto(_ request: JSON) async throws(Dropbox.Failure) -> JSON { try await self.contract.account.deleteProfilePhoto(request).body }

    public func getPhoto(argument: Dropbox.AccountAccountPhotoGetArg) async throws(Dropbox.Failure) -> [Byte] {
        try await self.contract.account.getPhoto(DropboxContracts1.Account.Request.GetPhotoHeaders(argument: argument)).body
    }

    public func setProfilePhoto(photo: Dropbox.AccountPhotoSourceArgBase64Data) async throws(Dropbox.Failure) -> Dropbox.AccountSetProfilePhotoResult {
        try await self.contract.account.setProfilePhoto(DropboxContracts1.Account.Request.SetProfilePhoto(photo: photo)).body
    }

    public func deleteProfilePhotoReply(_ request: JSON) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Account.Reply.DeleteProfilePhotoHeaders, JSON> {
        try await self.contract.account.deleteProfilePhoto(request)
    }

    public func getPhotoReply(argument: Dropbox.AccountAccountPhotoGetArg) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Account.Reply.GetPhotoHeaders, [Byte]> {
        try await self.contract.account.getPhoto(DropboxContracts1.Account.Request.GetPhotoHeaders(argument: argument))
    }

    public func setProfilePhotoReply(
        photo: Dropbox.AccountPhotoSourceArgBase64Data
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Account.Reply.SetProfilePhotoHeaders, Dropbox.AccountSetProfilePhotoResult> {
        try await self.contract.account.setProfilePhoto(DropboxContracts1.Account.Request.SetProfilePhoto(photo: photo))
    }
}

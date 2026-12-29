public import Dropbox_Contracts_3
public import Dropbox_Types
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path {
    public struct Users: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path {
    public var users: Dropbox.Path.Users { .init(contract: contract) }
}

extension Dropbox.Path.Users {
    public func getAccount(accountId: String) async throws(Dropbox.Failure) -> Dropbox.UsersBasicAccount {
        try await self.contract.users.getAccount(DropboxContracts3.Users.Request.GetAccount(accountId: accountId)).body
    }

    public func getAccountBatch(accountIds: [String]) async throws(Dropbox.Failure) -> [Dropbox.UsersBasicAccount] {
        try await self.contract.users.getAccountBatch(DropboxContracts3.Users.Request.GetAccountBatch(accountIds: accountIds)).body
    }

    public func getCurrentAccount() async throws(Dropbox.Failure) -> Dropbox.UsersFullAccount { try await self.contract.users.getCurrentAccount().body }

    public func getSpaceUsage() async throws(Dropbox.Failure) -> Dropbox.UsersSpaceUsage { try await self.contract.users.getSpaceUsage().body }

    public func getAccountReply(accountId: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.Users.Reply.GetAccountHeaders, Dropbox.UsersBasicAccount> {
        try await self.contract.users.getAccount(DropboxContracts3.Users.Request.GetAccount(accountId: accountId))
    }

    public func getAccountBatchReply(accountIds: [String]) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.Users.Reply.GetAccountBatchHeaders, [Dropbox.UsersBasicAccount]> {
        try await self.contract.users.getAccountBatch(DropboxContracts3.Users.Request.GetAccountBatch(accountIds: accountIds))
    }

    public func getCurrentAccountReply() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.Users.Reply.GetCurrentAccountHeaders, Dropbox.UsersFullAccount> {
        try await self.contract.users.getCurrentAccount()
    }

    public func getSpaceUsageReply() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts3.Users.Reply.GetSpaceUsageHeaders, Dropbox.UsersSpaceUsage> {
        try await self.contract.users.getSpaceUsage()
    }
}

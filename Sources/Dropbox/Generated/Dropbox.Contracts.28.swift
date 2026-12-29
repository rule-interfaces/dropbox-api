public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team {
    public struct Devices: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var devices: Dropbox.Path.Team.Devices { .init(contract: contract) }
}

extension Dropbox.Path.Team.Devices {
    public func listMemberDevices(
        teamMemberId: String,
        includeDesktopClients: Bool? = nil,
        includeMobileClients: Bool? = nil,
        includeWebSessions: Bool? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.TeamListMemberDevicesResult {
        try await self.contract.team.devices.listMemberDevices(
            DropboxContracts2.Team.Devices.Request.ListMemberDevices(
                teamMemberId: teamMemberId,
                includeDesktopClients: includeDesktopClients,
                includeMobileClients: includeMobileClients,
                includeWebSessions: includeWebSessions
            )
        ).body
    }

    public func listMembersDevices(_ request: Dropbox.TeamListMembersDevicesArg) async throws(Dropbox.Failure) -> Dropbox.TeamListMembersDevicesResult {
        try await self.contract.team.devices.listMembersDevices(request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listTeamDevices(_ request: Dropbox.TeamListTeamDevicesArg) async throws(Dropbox.Failure) -> Dropbox.TeamListTeamDevicesResult {
        try await self.contract.team.devices.listTeamDevices(request).body
    }

    public func revokeDeviceSession(_ request: Dropbox.TeamRevokeDeviceSessionArg) async throws(Dropbox.Failure) { _ = try await self.contract.team.devices.revokeDeviceSession(request) }

    public func revokeDeviceSessionBatch(revokeDevices: [Dropbox.TeamRevokeDeviceSessionArg]) async throws(Dropbox.Failure) -> Dropbox.TeamRevokeDeviceSessionBatchResult {
        try await self.contract.team.devices.revokeDeviceSessionBatch(DropboxContracts2.Team.Devices.Request.RevokeDeviceSessionBatch(revokeDevices: revokeDevices)).body
    }

    public func listMemberDevicesReply(
        teamMemberId: String,
        includeDesktopClients: Bool? = nil,
        includeMobileClients: Bool? = nil,
        includeWebSessions: Bool? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Devices.Reply.ListMemberDevicesHeaders, Dropbox.TeamListMemberDevicesResult> {
        try await self.contract.team.devices.listMemberDevices(
            DropboxContracts2.Team.Devices.Request.ListMemberDevices(
                teamMemberId: teamMemberId,
                includeDesktopClients: includeDesktopClients,
                includeMobileClients: includeMobileClients,
                includeWebSessions: includeWebSessions
            )
        )
    }

    public func listMembersDevicesReply(
        _ request: Dropbox.TeamListMembersDevicesArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Devices.Reply.ListMembersDevicesHeaders, Dropbox.TeamListMembersDevicesResult> {
        try await self.contract.team.devices.listMembersDevices(request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listTeamDevicesReply(
        _ request: Dropbox.TeamListTeamDevicesArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Devices.Reply.ListTeamDevicesHeaders, Dropbox.TeamListTeamDevicesResult> {
        try await self.contract.team.devices.listTeamDevices(request)
    }

    public func revokeDeviceSessionReply(
        _ request: Dropbox.TeamRevokeDeviceSessionArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Devices.Reply.RevokeDeviceSessionHeaders, HTTP.Reply.Nothing> {
        try await self.contract.team.devices.revokeDeviceSession(request)
    }

    public func revokeDeviceSessionBatchReply(
        revokeDevices: [Dropbox.TeamRevokeDeviceSessionArg]
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Devices.Reply.RevokeDeviceSessionBatchHeaders, Dropbox.TeamRevokeDeviceSessionBatchResult> {
        try await self.contract.team.devices.revokeDeviceSessionBatch(DropboxContracts2.Team.Devices.Request.RevokeDeviceSessionBatch(revokeDevices: revokeDevices))
    }
}

public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_5
public import Dropbox_Types_7
public import HTTP
public import HTTP_Router_Reply

extension Dropbox.Path.Team {
    public struct Reports: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var reports: Dropbox.Path.Team.Reports { .init(contract: contract) }
}

extension Dropbox.Path.Team.Reports {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getActivity(_ request: Dropbox.TeamReportsDateRange) async throws(Dropbox.Failure) -> Dropbox.TeamReportsGetActivityReport {
        try await self.contract.team.reports.getActivity(request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getDevices(_ request: Dropbox.TeamReportsDateRange) async throws(Dropbox.Failure) -> Dropbox.TeamReportsGetDevicesReport {
        try await self.contract.team.reports.getDevices(request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getMembership(_ request: Dropbox.TeamReportsDateRange) async throws(Dropbox.Failure) -> Dropbox.TeamReportsGetMembershipReport {
        try await self.contract.team.reports.getMembership(request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getStorage(_ request: Dropbox.TeamReportsDateRange) async throws(Dropbox.Failure) -> Dropbox.TeamReportsGetStorageReport {
        try await self.contract.team.reports.getStorage(request).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getActivityReply(
        _ request: Dropbox.TeamReportsDateRange
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Reports.Reply.GetActivityHeaders, Dropbox.TeamReportsGetActivityReport> {
        try await self.contract.team.reports.getActivity(request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getDevicesReply(
        _ request: Dropbox.TeamReportsDateRange
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Reports.Reply.GetDevicesHeaders, Dropbox.TeamReportsGetDevicesReport> {
        try await self.contract.team.reports.getDevices(request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getMembershipReply(
        _ request: Dropbox.TeamReportsDateRange
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Reports.Reply.GetMembershipHeaders, Dropbox.TeamReportsGetMembershipReport> {
        try await self.contract.team.reports.getMembership(request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getStorageReply(
        _ request: Dropbox.TeamReportsDateRange
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Reports.Reply.GetStorageHeaders, Dropbox.TeamReportsGetStorageReport> {
        try await self.contract.team.reports.getStorage(request)
    }
}

public import Coder
public import Dropbox_Contracts_2
public import Dropbox_Types
public import Dropbox_Types_1
public import Dropbox_Types_7
public import Dropbox_Types_8
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Dropbox.Path.Team {
    public struct LegalHolds: Sendable {
        package let contract: DropboxContracts.API
    }
}

extension Dropbox.Path.Team {
    public var legalHolds: Dropbox.Path.Team.LegalHolds { .init(contract: contract) }
}

extension Dropbox.Path.Team.LegalHolds {
    public func createPolicy(
        members: [String],
        name: String,
        description: String? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Dropbox.Failure) -> Dropbox.TeamLegalHoldsPolicyCreateResult {
        try await self.contract.team.legalHolds.createPolicy(
            DropboxContracts2.Team.LegalHolds.Request.CreatePolicy(members: members, name: name, description: description, endDate: endDate, startDate: startDate)
        ).body
    }

    public func getPolicy(id: String) async throws(Dropbox.Failure) -> Dropbox.TeamLegalHoldsGetPolicyResult {
        try await self.contract.team.legalHolds.getPolicy(DropboxContracts2.Team.LegalHolds.Request.GetPolicy(id: id)).body
    }

    public func listHeldRevisions(id: String) async throws(Dropbox.Failure) -> Dropbox.TeamLegalHoldsListHeldRevisionResult {
        try await self.contract.team.legalHolds.listHeldRevisions(DropboxContracts2.Team.LegalHolds.Request.ListHeldRevisions(id: id)).body
    }

    public func listHeldRevisionsContinue(id: String, cursor: String? = nil) async throws(Dropbox.Failure) -> Dropbox.TeamLegalHoldsListHeldRevisionResult {
        try await self.contract.team.legalHolds.listHeldRevisionsContinue(DropboxContracts2.Team.LegalHolds.Request.ListHeldRevisionsContinue(id: id, cursor: cursor)).body
    }

    public func listPolicies(_ request: Dropbox.TeamLegalHoldsListPoliciesArg) async throws(Dropbox.Failure) -> Dropbox.TeamLegalHoldsListPoliciesResult {
        try await self.contract.team.legalHolds.listPolicies(request).body
    }

    public func releasePolicy(id: String) async throws(Dropbox.Failure) { _ = try await self.contract.team.legalHolds.releasePolicy(DropboxContracts2.Team.LegalHolds.Request.ReleasePolicy(id: id)) }

    public func updatePolicy(id: String, description: String? = nil, members: [String]? = nil, name: String? = nil) async throws(Dropbox.Failure) -> Dropbox.TeamLegalHoldsPolicyUpdateResult {
        try await self.contract.team.legalHolds.updatePolicy(DropboxContracts2.Team.LegalHolds.Request.UpdatePolicy(id: id, description: description, members: members, name: name)).body
    }

    public func createPolicyReply(
        members: [String],
        name: String,
        description: String? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.CreatePolicyHeaders, Dropbox.TeamLegalHoldsPolicyCreateResult> {
        try await self.contract.team.legalHolds.createPolicy(
            DropboxContracts2.Team.LegalHolds.Request.CreatePolicy(members: members, name: name, description: description, endDate: endDate, startDate: startDate)
        )
    }

    public func getPolicyReply(id: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.GetPolicyHeaders, Dropbox.TeamLegalHoldsGetPolicyResult> {
        try await self.contract.team.legalHolds.getPolicy(DropboxContracts2.Team.LegalHolds.Request.GetPolicy(id: id))
    }

    public func listHeldRevisionsReply(
        id: String
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.ListHeldRevisionsHeaders, Dropbox.TeamLegalHoldsListHeldRevisionResult> {
        try await self.contract.team.legalHolds.listHeldRevisions(DropboxContracts2.Team.LegalHolds.Request.ListHeldRevisions(id: id))
    }

    public func listHeldRevisionsContinueReply(
        id: String,
        cursor: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.ListHeldRevisionsContinueHeaders, Dropbox.TeamLegalHoldsListHeldRevisionResult> {
        try await self.contract.team.legalHolds.listHeldRevisionsContinue(DropboxContracts2.Team.LegalHolds.Request.ListHeldRevisionsContinue(id: id, cursor: cursor))
    }

    public func listPoliciesReply(
        _ request: Dropbox.TeamLegalHoldsListPoliciesArg
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.ListPoliciesHeaders, Dropbox.TeamLegalHoldsListPoliciesResult> {
        try await self.contract.team.legalHolds.listPolicies(request)
    }

    public func releasePolicyReply(id: String) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.ReleasePolicyHeaders, HTTP.Reply.Nothing> {
        try await self.contract.team.legalHolds.releasePolicy(DropboxContracts2.Team.LegalHolds.Request.ReleasePolicy(id: id))
    }

    public func updatePolicyReply(
        id: String,
        description: String? = nil,
        members: [String]? = nil,
        name: String? = nil
    ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.LegalHolds.Reply.UpdatePolicyHeaders, Dropbox.TeamLegalHoldsPolicyUpdateResult> {
        try await self.contract.team.legalHolds.updatePolicy(DropboxContracts2.Team.LegalHolds.Request.UpdatePolicy(id: id, description: description, members: members, name: name))
    }
}

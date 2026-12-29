public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLegalHoldsPolicyCreateResult: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var members: Dropbox.TeamMembersInfo
        public var name: String
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Dropbox.TeamLegalHoldStatus
        public var activationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            members: Dropbox.TeamMembersInfo,
            name: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Dropbox.TeamLegalHoldStatus,
            activationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.members = members
            self.name = name
            self.startDate = startDate
            self.status = status
            self.activationTime = activationTime
            self.description = description
            self.endDate = endDate
        }
    }
}

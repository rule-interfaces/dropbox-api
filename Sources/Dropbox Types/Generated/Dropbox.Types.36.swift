public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_6
public import Dropbox_Types_8
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamEvent: Hashable, Sendable, JSON.Coded {
        public var details: Dropbox.TeamLogEventDetails
        public var eventCategory: Dropbox.TeamLogEventCategory
        public var eventType: Dropbox.TeamLogEventType
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actor: Dropbox.TeamLogActorLogInfo?
        public var assets: [Dropbox.TeamLogAssetLogInfo]?
        public var context: Dropbox.TeamLogContextLogInfo?
        public var involveNonTeamMember: Bool?
        public var origin: Dropbox.TeamLogOriginLogInfo?
        public var participants: [Dropbox.TeamLogParticipantLogInfo]?

        public init(
            details: Dropbox.TeamLogEventDetails,
            eventCategory: Dropbox.TeamLogEventCategory,
            eventType: Dropbox.TeamLogEventType,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actor: Dropbox.TeamLogActorLogInfo? = nil,
            assets: [Dropbox.TeamLogAssetLogInfo]? = nil,
            context: Dropbox.TeamLogContextLogInfo? = nil,
            involveNonTeamMember: Bool? = nil,
            origin: Dropbox.TeamLogOriginLogInfo? = nil,
            participants: [Dropbox.TeamLogParticipantLogInfo]? = nil
        ) {
            self.details = details
            self.eventCategory = eventCategory
            self.eventType = eventType
            self.timestamp = timestamp
            self.actor = actor
            self.assets = assets
            self.context = context
            self.involveNonTeamMember = involveNonTeamMember
            self.origin = origin
            self.participants = participants
        }
    }
}

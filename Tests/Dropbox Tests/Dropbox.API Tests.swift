import Byte
import Dropbox
import Dropbox_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Dropbox.API Tests` {}

extension `Dropbox.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func answering(
        _ status: IETF.RFC.`9110`.Status,
        _ body: Swift.String,
        _ type: Swift.String = "application/json"
    ) throws -> Dropbox.Path {
        let field = IETF.RFC.`9110`.Field(name: .contentType, value: try .init(type))
        return Dropbox.Path(
            Dropbox.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [field], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }
}

extension `Dropbox.API Tests` {
    @Test
    func `the example of a folder's entries is read, each as the kind its tag names`() async throws {
        let example = #"""
            {"cursor": "ZtkX9_EHj3x7PMkVuFIhwKYXEpwpLwyxp9vMKomUhllil9q7eWiAu", "entries": [
              {".tag": "file", "client_modified": "2015-05-12T15:50:38Z", "content_hash": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
               "file_lock_info": {"created": "2015-05-12T15:50:38Z", "is_lockholder": true, "lockholder_name": "Imaginary User"},
               "has_explicit_shared_members": false, "id": "id:a4ayc_80_OEAAAAAAAAAXw", "is_downloadable": true, "name": "Prime_Numbers.txt",
               "path_display": "/Homework/math/Prime_Numbers.txt", "path_lower": "/homework/math/prime_numbers.txt",
               "property_groups": [{"fields": [{"name": "Security Policy", "value": "Confidential"}], "template_id": "ptid:1a5n2i6d3OYEAAAAAAAAAYa"}],
               "rev": "a1c10ce0dd78", "server_modified": "2015-05-12T15:50:38Z",
               "sharing_info": {"modified_by": "dbid:AAH4f99T0taONIb-OurWxbNQ6ywGRopQngc", "parent_shared_folder_id": "84528192421", "read_only": true}, "size": 7212},
              {".tag": "folder", "id": "id:a4ayc_80_OEAAAAAAAAAXz", "name": "math", "path_display": "/Homework/math", "path_lower": "/homework/math",
               "sharing_info": {"parent_shared_folder_id": "84528192421", "read_only": false}}], "has_more": false}
            """#
        let entries = try await Self.answering(.ok, example).files.listFolder(path: "/Homework/math").entries

        guard case .file(let file) = entries.first, case .folder(let folder) = entries.last else {
            Issue.record("a file and a folder")
            return
        }
        #expect(entries.count == 2)
        #expect(file.size == 7212)
        #expect(file.fileLockInfo?.lockholderName == "Imaginary User")
        #expect(file.propertyGroups?.first?.fields.first?.value == "Confidential")
        #expect(folder.name == "math")
        #expect(folder.sharingInfo?.readOnly == false)
    }

    @Test
    func `the example of new members of a folder is sent, and the request is read back`() throws {
        let example = #"""
            {"custom_message": "Documentation for launch day", "members": [
              {"access_level": {".tag": "editor"}, "member": {".tag": "email", "email": "justin@example.com"}},
              {"access_level": {".tag": "viewer"}, "member": {".tag": "dropbox_id", "dropbox_id": "dbid:AAEufNrMPSPe0dMQijRP0N_aZtBJRm26W4Q"}}],
             "shared_folder_id": "84528192421"}
            """#
        let request = try Dropbox.API.Sharing.Request.AddFolderMember.coder.parse(json: Self.json(example))
        let call = Dropbox.API.Call.sharing(.addFolderMember(.init(request)))
        let sent = try Self.json(Self.text(Dropbox.API.router.request(for: call).content))

        #expect(request.members.first?.accessLevel == .editor(.init()))
        let (given, wanted) = (sent["members"].array ?? [], try Self.json(example)["members"].array ?? [])
        #expect(given.count == 2)
        #expect(given.map { $0["member"] } == wanted.map { $0["member"] })
        #expect(given.map { $0["access_level"] } == wanted.map { $0["access_level"] })
        #expect(sent["custom_message"] == .string("Documentation for launch day"))
        #expect(try Dropbox.API.Laws.reads(call))
    }

    @Test
    func `a tag that Dropbox adds later is kept whole`() async throws {
        let added = #"{".tag":"pooled","pool":{"id":7}}"#
        let usage = try await Self.answering(.ok, #"{"used":1,"allocation":\#(added)}"#).users.getSpaceUsage()

        #expect(usage.allocation == .other(try Self.json(added)))
    }

    @Test
    func `an event of the team log, one of 650 kinds, is read and written`() throws {
        let example = #"{".tag":"member_change_status_details","new_value":{".tag":"active"}}"#
        let details = try Dropbox.TeamLogEventDetails.coder.parse(json: Self.json(example))

        guard case .memberChangeStatusDetails = details else {
            Issue.record("a change of a member's status")
            return
        }
        #expect(try Dropbox.TeamLogEventDetails.coder.json(details) == Self.json(example))
    }

    @Test(arguments: [
        (Dropbox.API.Call.files(.listFolder(.init(.init(path: "")))), "/2/files/list_folder"),
        (Dropbox.API.Call.files(.listFolderContinue(.init(.init(cursor: "c")))), "/2/files/list_folder/continue"),
        (Dropbox.API.Call.users(.getCurrentAccount(.init())), "/2/users/get_current_account"),
        (Dropbox.API.Call.files(.download(.init(.init(argument: .init(path: "/é"))))), "/2/files/download"),
    ])
    func `calls of each kind are read back`(call: Dropbox.API.Call, path: Swift.String) throws {
        #expect(try Dropbox.API.router.request(for: call).target.reference?.hasSuffix(path) == true)
        #expect(try Dropbox.API.Laws.reads(call))
    }
}

extension `Dropbox.API Tests` {
    @Test(
        arguments: [
            (
                .conflict, "application/json",
                #"{"error_summary":"path/not_found/..","error":{".tag":"path","path":{".tag":"not_found"}}}"#,
                "path/not_found", "path/not_found/.."
            ),
            (
                .conflict, "application/json",
                #"{"error_summary":"other/...","error":{".tag":"other"},"user_message":{"locale":"en","text":"Try again."}}"#,
                "other", "Try again."
            ),
            (
                .init(429), "application/json",
                #"{"error_summary":"too_many_requests/..","error":{"reason":{".tag":"too_many_requests"},"retry_after":15}}"#,
                "too_many_requests", "too_many_requests/.."
            ),
            (.badRequest, "text/plain; charset=utf-8", "Error in call: bad path", nil, "Error in call: bad path"),
            (.badGateway, "text/html", "<html></html>", nil, nil),
        ] as [(IETF.RFC.`9110`.Status, Swift.String, Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives the tags of Dropbox's error and its words`(
        status: IETF.RFC.`9110`.Status,
        type: Swift.String,
        body: Swift.String,
        code: Swift.String?,
        reason: Swift.String?
    ) async throws {
        let dropbox = try Self.answering(status, body, type)

        await #expect(throws: Dropbox.Failure.refused(status, code: code, reason: reason)) {
            _ = try await dropbox.files.listFolder(path: "/none")
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Dropbox.Failure.refused(.conflict, code: "path/not_found", reason: "path/not_found/..")
        var response = HTTP.Router.Response(status: .ok)
        try Dropbox.Failure.refusal.serialize(failure, into: &response)

        #expect(try Dropbox.Failure.refusal.parse(&response) == failure)
    }
}

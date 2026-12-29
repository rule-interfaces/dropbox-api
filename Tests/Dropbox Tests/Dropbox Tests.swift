#if HTTPClient
    import Byte
    import Dropbox
    import Dropbox_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Dropbox Tests` {}

    extension `Dropbox Tests` {
        static let file =
            #"{"name":"Prime_Numbers.txt","id":"id:a4ayc_80_OEAAAAAAAAAXw","client_modified":"2015-05-12T15:50:38Z","server_modified":"2015-05-12T15:50:38Z","rev":"a1c10ce0dd78","size":7212}"#

        static func bytes(_ text: Swift.String) -> [Byte] { text.utf8.map(Byte.init(bitPattern:)) }

        static func text(_ content: [Byte]?) -> Swift.String? {
            content.map { Swift::String(decoding: $0.map(\.bitPattern), as: UTF8.self) }
        }

        static func request(
            answering body: Swift.String,
            _ headers: IETF.RFC.`9110`.Message.Headers = [],
            as member: Dropbox.Member? = nil,
            in root: Dropbox.Root? = nil,
            for call: (Dropbox.Path) async throws -> Void
        ) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: headers, content: Self.bytes(body))
            }
            let client = try Dropbox.client(at: Dropbox.origin(), token: "sl.token", as: member, in: root, over: network)
            try await call(Dropbox.Path(Dropbox.API(over: client)))
            return try #require(asked.withLock { $0.first })
        }
    }

    extension `Dropbox Tests` {
        @Test
        func `a call sends its argument as JSON in the body, with the token, the member and the path root`() async throws {
            let request = try await Self.request(answering: #"{"entries":[],"cursor":"c","has_more":false}"#, as: .user("dbmid:1"), in: .namespace("7")) {
                let result = try await $0.files.listFolder(path: "/Homework/math", recursive: false)
                #expect(result.cursor == "c")
            }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.dropboxapi.com/2/files/list_folder")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer sl.token"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(request.headers[Dropbox.Member.user("").name].map(\.text) == ["dbmid:1"])
            #expect(request.headers[Dropbox.Root.name].map(\.text) == [#"{".tag":"namespace_id","namespace_id":"7"}"#])
            #expect(Self.text(request.content) == #"{"path":"/Homework/math","recursive":false}"#)
        }

        @Test
        func `a call without an argument sends no body and no content type`() async throws {
            let request = try await Self.request(answering: #"{"used":314159265,"allocation":{".tag":"individual","allocated":10000000000}}"#) {
                let usage = try await $0.users.getSpaceUsage()
                #expect(usage.used == 314_159_265)
            }

            #expect(request.target.reference == "https://api.dropboxapi.com/2/users/get_space_usage")
            #expect(request.content?.isEmpty != false)
            #expect(request.headers[.contentType].isEmpty)
        }

        @Test
        func `an upload sends the bytes to the content host, and its argument as ASCII in a header`() async throws {
            let request = try await Self.request(answering: Self.file, as: .admin("dbmid:2")) {
                let file = try await $0.files.upload(.init(argument: .init(path: "/é😀.txt", mode: .update(.init(update: "a1c10ce0dd78")))), Self.bytes("1 2 3"))
                #expect(file.size == 7212)
            }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://content.dropboxapi.com/2/files/upload")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer sl.token"])
            #expect(request.headers[Dropbox.Member.admin("").name].map(\.text) == ["dbmid:2"])
            #expect(request.headers[.contentType].map(\.text) == ["application/octet-stream"])
            #expect(
                request.headers[.init(unchecked: "Dropbox-API-Arg")].map { $0.text.lowercased() }
                    == [#"{"path":"/\u00e9\ud83d\ude00.txt","mode":{".tag":"update","update":"a1c10ce0dd78"}}"#]
            )
            #expect(Self.text(request.content) == "1 2 3")
        }

        @Test
        func `a download gives the bytes, and its result from a header of the reply`() async throws {
            let result = IETF.RFC.`9110`.Field(name: .init(unchecked: "Dropbox-API-Result"), value: try .init(Self.file))
            let request = try await Self.request(answering: "2 3 5 7", [result]) {
                let reply = try await $0.files.downloadReply(argument: .init(path: "/Homework/math/Prime_Numbers.txt"))
                #expect(Self.text(reply.body) == "2 3 5 7")
                #expect(reply.headers.result.name == "Prime_Numbers.txt")
                #expect(reply.headers.result.rev == "a1c10ce0dd78")
            }

            #expect(request.target.reference == "https://content.dropboxapi.com/2/files/download")
            #expect(request.headers[.init(unchecked: "Dropbox-API-Arg")].map(\.text) == [#"{"path":"/Homework/math/Prime_Numbers.txt"}"#])
            #expect(request.content?.isEmpty != false)
            #expect(request.headers[.contentType].isEmpty)
        }

        @Test
        func `the call that waits for a change sends its host no token, no member and no path root`() async throws {
            let request = try await Self.request(answering: #"{"changes":true}"#, as: .user("dbmid:1"), in: .home) {
                let result = try await $0.files.listFolderLongpoll(cursor: "c", timeout: 30)
                #expect(result.changes)
            }

            #expect(request.target.reference == "https://notify.dropboxapi.com/2/files/list_folder/longpoll")
            #expect(request.headers[.authorization].isEmpty)
            #expect(request.headers[Dropbox.Member.user("").name].isEmpty)
            #expect(request.headers[Dropbox.Root.name].isEmpty)
        }
    }
#endif

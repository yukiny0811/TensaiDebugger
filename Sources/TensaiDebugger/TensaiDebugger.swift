// The Swift Programming Language
// https://docs.swift.org/swift-book

import OSLog

public enum

let signposter = OSSignposter(
    subsystem: "com.yukiny.Atoly",
    category: .pointsOfInterest
)

let log = OSLog(subsystem: "com.yukiny.Atoly", category: "signpost")

func signpost(_ name: StaticString, @_implicitSelfCapture _ process: @escaping () -> Void) {
    let interval_draw = signposter.beginInterval(name)
    process()
    signposter.endInterval(name, interval_draw)
}

func signpost<T: Sendable>(_ name: StaticString, payload: String = "", @_implicitSelfCapture _ process: @Sendable @escaping () async throws -> T) async throws -> T {
    let task = Task {
        let interval_draw = signposter.beginInterval(name)
        defer { signposter.endInterval(name, interval_draw) }
        let result = try await process()
        return result
    }
    return try await task.value
}

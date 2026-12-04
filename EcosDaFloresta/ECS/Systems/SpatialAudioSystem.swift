import AVFoundation
import GameplayKit
import SpriteKit

/// Drives an `AVAudioEnvironmentNode` from ECS data: every entity with an
/// `AudioSourceComponent` becomes a positional sound, and the entity with a
/// `ListenerComponent` is the listener. Registered in `EntityManager` like
/// any other system.
final class SpatialAudioSystem: EntitySystem {
    private let engine = AVAudioEngine()
    private let environment = AVAudioEnvironmentNode()
    private var sources: [AudioSourceComponent] = []
    private var listener: ListenerComponent?

    init() {
        configureAudioSession()
        engine.attach(environment)
        engine.connect(environment, to: engine.mainMixerNode, format: nil)
        environment.reverbParameters.enable = true
        environment.reverbParameters.level = -20
    }

    private func configureAudioSession() {
        #if os(iOS)
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        try? AVAudioSession.sharedInstance().setActive(true)
        #endif
    }

    // MARK: - EntitySystem

    func addComponent(foundIn entity: GKEntity) {
        if let source = entity.component(ofType: AudioSourceComponent.self) {
            addSource(source)
        }
        if let listener = entity.component(ofType: ListenerComponent.self) {
            self.listener = listener
        }
    }

    func removeComponent(foundIn entity: GKEntity) {
        if let source = entity.component(ofType: AudioSourceComponent.self) {
            removeSource(source)
        }
        if let listener = entity.component(ofType: ListenerComponent.self), listener === self.listener {
            self.listener = nil
        }
    }

    func update(deltaTime seconds: TimeInterval) {
        guard let listener else { return }
        let listenerPosition = listener.position
        environment.listenerPosition = listenerPosition
        environment.listenerAngularOrientation = listener.angularOrientation
        for source in sources {
            let position = source.position
            source.playerNode.position = position
            source.playerNode.volume = volume(at: position.distance(to: listenerPosition), for: source)
        }
    }

    // MARK: - Sources

    private func addSource(_ source: AudioSourceComponent) {
        sources.append(source)
        engine.attach(source.playerNode)
        let format = source.audioFile?.processingFormat
            ?? AVAudioFormat(standardFormatWithSampleRate: 44100, channels: 1)!
        engine.connect(source.playerNode, to: environment, format: format)
        source.playerNode.position = source.position
        source.playerNode.renderingAlgorithm = .HRTFHQ
        if engine.isRunning { play(source) }
    }

    private func removeSource(_ source: AudioSourceComponent) {
        source.playerNode.stop()
        engine.disconnectNodeOutput(source.playerNode)
        engine.detach(source.playerNode)
        sources.removeAll { $0 === source }
    }

    // MARK: - Playback

    func start() {
        guard !engine.isRunning else { return }
        try? engine.start()
        for source in sources {
            guard source.audioFile != nil else { continue }
            schedule(source: source)
            source.playerNode.play()
        }
    }

    func play(_ source: AudioSourceComponent) {
        guard engine.isRunning, source.audioFile != nil else { return }
        schedule(source: source)
        source.playerNode.play()
    }

    func stop(_ source: AudioSourceComponent) {
        source.playerNode.stop()
    }

    // MARK: - Private

    // Tries gapless buffer loop first; falls back to completion-handler loop for formats
    // where AVAudioFile.length is imprecise (e.g. VBR MP3).
    private func schedule(source: AudioSourceComponent) {
        guard let file = source.audioFile else { return }
        file.framePosition = 0

        if source.loops,
           let buffer = AVAudioPCMBuffer(
               pcmFormat: file.processingFormat,
               frameCapacity: AVAudioFrameCount(file.length)
           ),
           (try? file.read(into: buffer)) != nil,
           buffer.frameLength > 0 {
            source.playerNode.scheduleBuffer(buffer, at: nil, options: .loops)
            return
        }

        source.playerNode.scheduleFile(file, at: nil) { [weak self, weak source] in
            guard let self, let source, source.loops else { return }
            self.schedule(source: source)
        }
    }

    private func volume(at distance: Float, for source: AudioSourceComponent) -> Float {
        min(1.0, pow(source.referenceDistance / max(distance, 1), 2.0))
    }
}

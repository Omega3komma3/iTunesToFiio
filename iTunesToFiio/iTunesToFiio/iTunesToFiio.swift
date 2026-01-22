//
//  main.swift
//  iTunesToFiio
//
//  Created by Omega3komma3 on 22.01.26.
//

import Foundation
import ArgumentParser


@main
struct iTunesToFiio: ParsableCommand{

	@Option(name: [.customShort("i"), .customLong("input")], help: "Path to .m3u or .m3u8 file exported from iTunes/ Music \n")
	var inPath: String
	
	@Option(name: [.customShort("o"), .customLong("origin")], help: "Path to iTunes/ Music library that gets replaced \n")
	var MusicPath: String
	
	@Option(name: [.customShort("n"), .customLong("new")], help: "Path to Fiio library\n")
	var FiioPath: String = "/storage/external_sd1"


	mutating func run() throws {
		let Playlist = ReadPlaylist(path: inPath)
		let Replaced = ReplaceText(replace: MusicPath, with: FiioPath, inText: Playlist)
		
		let Directory = URL(fileURLWithPath: inPath).deletingLastPathComponent()
		let FileName = URL(fileURLWithPath: inPath).deletingPathExtension().lastPathComponent
		WriteToFile(path: Directory, name: FileName, playlist: Replaced)
	}
}

func ReadPlaylist(path: String) -> String {
	guard let PlaylistRaw = try? Data(contentsOf: URL(fileURLWithPath: path))
	else {
		print("File could not be read")
		return ""
	}
	
	let text = String(decoding: PlaylistRaw, as: UTF8.self)
	let Lines = text.split(whereSeparator: \.isNewline).map(String.init)
	let FilteredLines = Lines.filter { !$0.trimmingCharacters(in: .whitespaces).hasPrefix("#") }
	let Playlist = FilteredLines.joined(separator: "\n")
	
	return Playlist
}

func ReplaceText(replace: String, with: String, inText: String)->String {
	return inText.replacingOccurrences(of: replace, with: with)
}

func WriteToFile(path: URL, name: String, playlist: String) {
	let fileName = "\(name).playlist.m3u8"
	let fileURL = path.appendingPathComponent(fileName)
	
	do {
		try playlist.write(to: fileURL, atomically: true, encoding: .utf8)
	} catch {
		print("Failed to write to file: \(error)")
	}
}

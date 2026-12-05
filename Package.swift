// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(name: "Proscenium",
                      platforms: [.macOS(.v15)],
                      products: [.library(name: "Proscenium",
                                          targets: ["Proscenium"])],
                      dependencies: [.package(url: "https://github.com/zilmarinen/Deltille.git",
                                              branch: "main"),
                                     .package(url: "https://github.com/nicklockwood/Euclid.git",
                                              branch: "main")],
                      targets: [.target(name: "Proscenium",
                                        dependencies: ["Deltille",
                                                       "Euclid"],
                                        resources: [.process("Shaders")])])

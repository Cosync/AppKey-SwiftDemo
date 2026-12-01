//
//  ExtensionManager.swift
//  appkey
//
//  Licensed to the Apache Software Foundation (ASF) under one
//  or more contributor license agreements.  See the NOTICE file
//  distributed with this work for additional information
//  regarding copyright ownership.  The ASF licenses this file
//  to you under the Apache License, Version 2.0 (the
//  "License"); you may not use this file except in compliance
//  with the License.  You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
//  Unless required by applicable law or agreed to in writing,
//  software distributed under the License is distributed on an
//  "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
//  KIND, either express or implied.  See the License for the
//  specific language governing permissions and limitations
//  under the License.
//
//  Created by Tola Voeung on 8/10/24.
//

import Foundation
import SwiftUI

enum AppStyle {
    static let buttonBackground = LinearGradient(
        colors: [
            Color(.sRGB, red: 70.0 / 255, green: 56.0 / 255, blue: 171.0 / 255, opacity: 1),
            Color(.sRGB, red: 22.0 / 255, green: 7.0 / 255, blue: 124.0 / 255, opacity: 1)
        ],
        startPoint: .leading,
        endPoint: .trailing
    )
}

@available(macOS 13.0, *)
extension Binding {
    func onTextChange(_ handler: @escaping (Value) -> Void) -> Binding<Value> {
        Binding(
            get: { self.wrappedValue },
            set: { newValue in
                self.wrappedValue = newValue
                handler(newValue)
            }
        )
    }
}

 

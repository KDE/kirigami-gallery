/*
 *   Copyright 2018 Marco Martin <mart@kde.org>
 *   Copyright 2024 ivan tkachenko <me@ratijas.tk>
 *
 *   This program is free software; you can redistribute it and/or modify
 *   it under the terms of the GNU Library General Public License as
 *   published by the Free Software Foundation; either version 2 or
 *   (at your option) any later version.
 *
 *   This program is distributed in the hope that it will be useful,
 *   but WITHOUT ANY WARRANTY; without even the implied warranty of
 *   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *   GNU Library General Public License for more details
 *
 *   You should have received a copy of the GNU Library General Public
 *   License along with this program; if not, write to the
 *   Free Software Foundation, Inc.,
 *   51 Franklin Street, Fifth Floor, Boston, MA  02110-1301, USA.
 */

pragma ComponentBehavior: Bound

import QtQuick

import org.kde.ki18n
import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.dialogs as KD

import org.kde.kirigami2.gallery as KG

KD.Dialog {
    id: root

    required property var page

    title: page.title

    KC.SelectableLabel {
        text: root.page.description
    }

    implicitWidth: Platform.Units.gridUnit * 20
    padding: Platform.Units.largeSpacing

    customFooterActions: [
        KC.Action {
            text: KI18n.i18nc("@action: open the web page for the page's source code", "Source code…")
            enabled: root.page.sourceUrl.toString() !== ""
            onTriggered: Qt.openUrlExternally(root.page.sourceUrl)
        },
        KC.Action {
            text: KI18n.i18nc("@action: open the api.kde.org webpage for the page", "API…")
            enabled: root.page.apiUrl.toString() !== ""
            onTriggered: Qt.openUrlExternally(root.page.apiUrl)
        }
    ]
}

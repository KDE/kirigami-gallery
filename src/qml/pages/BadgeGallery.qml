/*
 *   SPDX-FileCopyrightText: 2026 Nate Graham <nate@kde.org>
 *
 *   SPDX-License-Identifier: LGPL-2.0-or-later
 */

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: page

    KL.ColumnView.fillWidth: true

    KL.FormLayout {
        anchors.fill: parent

        Item {
            KL.FormData.label: qsTr("Number badges")
            KL.FormData.isSection: true
        }
        KC.Badge {
            KL.FormData.label: qsTr("Short number:")
            text: "1"
        }
        KC.Badge {
            KL.FormData.label: qsTr("Skinny Roman numeral:")
            text: "III"
        }
        KC.Badge {
            KL.FormData.label: qsTr("Medium number:")
            text: "25"
        }
        KC.Badge {
            KL.FormData.label: qsTr("Large number:")
            text: "999"
        }
        KC.Badge {
            KL.FormData.label: qsTr("Very large number:")
            text: qsTr("99,999")
        }
        KC.Badge {
            KL.FormData.label: qsTr("Negative number:")
            text: qsTr("-666")
            type: KC.Badge.Type.Error
        }

        Item {
            KL.FormData.label: qsTr("Badges with text")
            KL.FormData.isSection: true
        }
        KC.Badge {
            KL.FormData.label: qsTr("Default background and text color:")
            text: qsTr("New!")
        }
        KC.Badge {
            KL.FormData.label: qsTr("Icon + label, positive:")
            icon.name: "lock-symbolic"
            text: qsTr("Encrypted")
            type: KC.Badge.Type.Positive
        }
        KC.Badge {
            KL.FormData.label: qsTr("Icon + label, warning:")
            icon.name: "unlock-symbolic"
            text: qsTr("Unencrypted")
            type: KC.Badge.Type.Warning
        }
        KC.Badge {
            KL.FormData.label: qsTr("Icon + label with custom  background color:")
            icon.name: "favorite-favorited-symbolic"
            text: qsTr("Favorite")
            customColor: Platform.Theme.visitedLinkColor
        }
        KC.Badge {
            KL.FormData.label: qsTr("Super compact versions with icons and all custom colors:")
            text: qsTr("Integrated GPU")
            padding: 0
            icon.name: "battery-profile-powersave-symbolic"
            customColor: "powderblue"
            customTextColor: "blue"
        }
        KC.Badge {
            text: qsTr("Dedicated GPU")
            padding: 0
            icon.name: "edit-bomb-symbolic"
            customColor: "lightgreen"
            customTextColor: "darkgreen"
        }
        KC.Badge {
            KL.FormData.label: qsTr("Awkwardly long string, bounded length:")
            Layout.maximumWidth: 150
            text: qsTr("Turbo-encabulated; always fresh, never frozen")
            type: KC.Badge.Type.Positive
        }
        KC.Badge {
            KL.FormData.label: qsTr("Icon + awkwardly long string, bounded length:")
            Layout.maximumWidth: 150
            icon.name: "edit-bomb-symbolic"
            text: qsTr("The computer is about to explode; please proceed calmly to the nearest exit")
            type: KC.Badge.Type.Error
        }

        Item {
            KL.FormData.label: "Icons-only badges"
            KL.FormData.isSection: true
        }
        KC.Badge {
            KL.FormData.label: qsTr("Symbolic icon:")
            icon.name: "state-warning"
            type: KC.Badge.Type.Warning
        }
        KC.Badge {
            KL.FormData.label: qsTr("Large symbolic re-colored icon:")
            icon.name: "weather-freezing-scattered-rain-storm-day-symbolic"
            icon.width: Platform.Units.iconSizes.large
            icon.height: Platform.Units.iconSizes.large
            icon.color: "gray"
            type: KC.Badge.Type.Error
        }
        KC.Badge {
            KL.FormData.label: qsTr("Non-symbolic icon:")
            icon.name: "kde"
        }
    }
}


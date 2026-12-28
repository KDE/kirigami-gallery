/*
 *   SPDX-FileCopyrightText: 2026 Nate Graham <nate@kde.org>
 *
 *   SPDX-License-Identifier: LGPL-2.0-or-later
 */

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

import org.kde.ki18n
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
            KL.FormData.label: KI18n.i18nc("@title", "Number badges")
            KL.FormData.isSection: true
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Short number:")
            text: "1"
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Skinny Roman numeral:")
            text: "III"
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Medium number:")
            text: "25"
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Large number:")
            text: "999"
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Very large number:")
            text: "99,999"
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Negative number:")
            text: "-666"
            type: KC.Badge.Type.Error
        }

        Item {
            KL.FormData.label: KI18n.i18nc("@title", "Badges with text")
            KL.FormData.isSection: true
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Default background and text color:")
            text: KI18n.i18nc("@label", "New!")
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Icon + label, positive:")
            icon.name: "lock-symbolic"
            text: KI18n.i18nc("@label", "Encrypted")
            type: KC.Badge.Type.Positive
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Icon + label, warning:")
            icon.name: "unlock-symbolic"
            text: KI18n.i18nc("@label", "Unencrypted")
            type: KC.Badge.Type.Warning
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Icon + label with custom  background color:")
            icon.name: "favorite-favorited-symbolic"
            text: KI18n.i18nc("@label", "Favorite")
            customColor: Platform.Theme.visitedLinkColor
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Super compact versions with icons and all custom colors:")
            text: KI18n.i18nc("@label", "Integrated GPU")
            padding: 0
            icon.name: "battery-profile-powersave-symbolic"
            customColor: "powderblue"
            customTextColor: "blue"
        }
        KC.Badge {
            text: KI18n.i18nc("@label", "Dedicated GPU")
            padding: 0
            icon.name: "edit-bomb-symbolic"
            customColor: "lightgreen"
            customTextColor: "darkgreen"
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Awkwardly long string, bounded length:")
            Layout.maximumWidth: 150
            text: KI18n.i18nc("@label", "Turbo-encabulated; always fresh, never frozen")
            type: KC.Badge.Type.Positive
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Icon + awkwardly long string, bounded length:")
            Layout.maximumWidth: 150
            icon.name: "edit-bomb-symbolic"
            text: KI18n.i18nc("@label", "The computer is about to explode; please proceed calmly to the nearest exit")
            type: KC.Badge.Type.Error
        }

        Item {
            KL.FormData.label: KI18n.i18nc("@title", "Icons-only badges")
            KL.FormData.isSection: true
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Symbolic icon:")
            icon.name: "state-warning"
            type: KC.Badge.Type.Warning
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Large symbolic re-colored icon:")
            icon.name: "weather-freezing-scattered-rain-storm-day-symbolic"
            icon.width: Platform.Units.iconSizes.large
            icon.height: Platform.Units.iconSizes.large
            icon.color: "gray"
            type: KC.Badge.Type.Error
        }
        KC.Badge {
            KL.FormData.label: KI18n.i18nc("@label", "Non-symbolic icon:")
            icon.name: "kde"
        }
    }
}


/*
 *   Copyright 2018 Eike Hein <mart@kde.org>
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
import QtQuick.Controls as QQC2
import QtQuick.Layouts

import org.kde.ki18n
import org.kde.kirigami.platform as Platform
import org.kde.kirigami.primitives as Primitives
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: page

    KL.ColumnView.fillWidth: true

    ColumnLayout {
        spacing: Platform.Units.largeSpacing

        KC.InlineMessage {
            Layout.fillWidth: true

            visible: true

            text: KI18n.i18nc("@info", "This is an informational inline message (the default type). Use it for example to announce a result or provide commentary.")
        }

        KC.InlineMessage {
            Layout.fillWidth: true

            visible: true

            type: KC.MessageType.Positive

            text: KI18n.i18nc("@info", "This is a positive inline message. Use it for example to announce a successful result or the successful completion of a procedure.")
        }

        KC.InlineMessage {
            Layout.fillWidth: true

            visible: true

            type: KC.MessageType.Warning

            text: KI18n.i18nc("@info", "This is a warning inline message. Use it for example to provide critical guidance or warn about something that is not going to work.")
        }

        KC.InlineMessage {
            Layout.fillWidth: true

            visible: true

            type: KC.MessageType.Error

            text: KI18n.i18nc("@info", "This is an error inline message. Use it for example to announce something has gone wrong or that input will not be accepted.")
        }

        Primitives.Separator {
            Layout.fillWidth: true
        }

        KC.InlineMessage {
            Layout.fillWidth: true

            visible: true

            icon.source: "system-run"

            text: KI18n.i18nc("@info", "Inline messages can optionally have a custom icon set.")
        }

        KC.InlineMessage {
            Layout.fillWidth: true

            visible: true

            text: KI18n.i18nc("@info", "You can use rich text in inline messages and optionally handle clicks on links (opens in browser): <a href=\"https://www.kde.org\">https://www.kde.org/<a/>")

            onLinkActivated: link => Qt.openUrlExternally(link)
        }

        KC.InlineMessage {
            Layout.fillWidth: true

            visible: true

            showCloseButton: true

            text: KI18n.i18nc("@info", "Inline messages can have an optional close button.")
        }

        KC.InlineMessage {
            id: actionsMessage

            Layout.fillWidth: true

            visible: true

            readonly property string initialText: KI18n.i18nc("@info", "Inline messages can have optional actions.")

            text: initialText

            actions: [
                KC.Action {
                    enabled: actionsMessage.text == actionsMessage.initialText

                    text: KI18n.i18nc("@action", "Add text")
                    icon.name: "list-add"

                    onTriggered: {
                        actionsMessage.text = KI18n.i18nc("@info", "%1 Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.", actionsMessage.initialText);
                    }
                },
                KC.Action {
                    enabled: actionsMessage.text != actionsMessage.initialText

                    text: KI18n.i18nc("@action", "Reset text")
                    icon.name: "list-remove"

                    onTriggered: actionsMessage.text = actionsMessage.initialText
                }
            ]
        }

        Primitives.Separator {
            Layout.fillWidth: true
        }

        ColumnLayout {
            Layout.alignment: Qt.AlignHCenter
            Layout.minimumWidth: 1

            spacing: Platform.Units.smallSpacing

            KC.SelectableLabel {
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter

                text: KI18n.i18nc("@label", "Inline messages are initially hidden and animate when revealed. Try it!")
                wrapMode: Text.WordWrap
            }

            QQC2.Button {
                Layout.alignment: Qt.AlignHCenter

                enabled: !toggleMessage.visible

                text: KI18n.i18nc("@action", "Show additional message")
                icon.name: "list-add"

                onClicked: toggleMessage.visible = true
            }
        }

        KC.InlineMessage {
            id: toggleMessage

            Layout.fillWidth: true

            visible: false

            type: KC.MessageType.Warning

            text: KI18n.i18nc("@info", "Boo!")

            actions: [
                KC.Action {
                    text: KI18n.i18nc("@action", "Shush")
                    icon.name: "dialog-cancel"

                    onTriggered: toggleMessage.visible = false
                }
            ]
        }

    }
}

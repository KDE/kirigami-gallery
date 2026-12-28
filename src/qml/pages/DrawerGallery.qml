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
import QtQuick.Controls as QQC2
import QtQuick.Layouts

import org.kde.ki18n
import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: root

    KL.ColumnView.fillWidth: true

    actions: [
        KC.Action {
            text: KI18n.i18nc("@action", "Action 1")
            icon.name: "bookmarks"
            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@info", "Action 1 clicked"))
        },
        KC.Action {
            text: KI18n.i18nc("@action", "Disabled Action")
            icon.name: "folder"
            enabled: false
        },
        KC.Action {
            text: KI18n.i18nc("@action", "Action 3")
            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@info", "Action 3 clicked"))
        }
    ]

    KC.OverlayDrawer {
        id: modalBottomDrawer
        edge: Qt.BottomEdge
        parent: QQC2.Overlay.overlay
        contentItem: ColumnLayout {
            KC.SelectableLabel {
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
                text: KI18n.i18nc("@info", "A modal bottom drawer will span for the whole application window width and will darken the rest of the app. Clicking on a darkened will dismiss the drawer.")
            }
            QQC2.Button {
                Layout.alignment: Qt.AlignRight
                text: KI18n.i18nc("@action", "Close")
                onClicked: modalBottomDrawer.close()
            }
        }
    }

    KC.OverlayDrawer {
        id: inlineBottomDrawer
        edge: Qt.BottomEdge
        modal: false

        contentItem: ColumnLayout {
            KC.SelectableLabel {
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
                text: KI18n.i18nc("@label", "An inline bottom drawer covers the whole application width but lets the uncovered pieces to still be interacted with.")
            }
            QQC2.Button {
                Layout.alignment: Qt.AlignRight
                text: KI18n.i18nc("@action", "Close")
                onClicked: inlineBottomDrawer.close()
            }
        }
    }

    KC.OverlayDrawer {
        id: modalTopDrawer
        edge: Qt.TopEdge
        parent: QQC2.Overlay.overlay
        contentItem: ColumnLayout {
            KC.SelectableLabel {
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
                text: KI18n.i18nc("@label", "A modal top drawer will span for the whole application window width and will darken the rest of the app. Clicking on the darkened area will dismiss the drawer.")
            }
            QQC2.Button {
                Layout.alignment: Qt.AlignRight
                text: KI18n.i18nc("@action", "Close")
                onClicked: modalTopDrawer.close()
            }
        }
    }

    KC.OverlayDrawer {
        id: inlineTopDrawer
        edge: Qt.TopEdge
        modal: false

        contentItem: ColumnLayout {
            KC.SelectableLabel {
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
                text: KI18n.i18nc("@label", "An inline top drawer covers the whole application width but lets the uncovered pieces to still be interacted with.")
            }
            QQC2.Button {
                Layout.alignment: Qt.AlignRight
                text: KI18n.i18nc("@action", "Close")
                onClicked: inlineTopDrawer.close()
            }
        }
    }

    ColumnLayout {
        spacing: Platform.Units.smallSpacing

        QQC2.Button {
            text: KI18n.i18nc("@action", "Left Global Drawer")
            Layout.alignment: Qt.AlignHCenter
            onClicked: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).globalDrawer.open()
        }
        QQC2.Button {
            text: KI18n.i18nc("@action", "Right Context Drawer")
            Layout.alignment: Qt.AlignHCenter
            visible: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).contextDrawer
            onClicked: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).contextDrawer.open()
        }
        QQC2.Button {
            text: KI18n.i18nc("@action", "Modal Bottom Drawer")
            Layout.alignment: Qt.AlignHCenter
            onClicked: modalBottomDrawer.open()
        }
        QQC2.Button {
            text: KI18n.i18nc("@action", "Inline Bottom Drawer")
            Layout.alignment: Qt.AlignHCenter
            onClicked: inlineBottomDrawer.open()
        }
        QQC2.Button {
            text: KI18n.i18nc("@action", "Modal Top Drawer")
            Layout.alignment: Qt.AlignHCenter
            onClicked: modalTopDrawer.open()
        }
        QQC2.Button {
            text: KI18n.i18nc("@action", "Inline Top Drawer")
            Layout.alignment: Qt.AlignHCenter
            onClicked: inlineTopDrawer.open()
        }
    }
}

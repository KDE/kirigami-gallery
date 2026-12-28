/*
 *   Copyright 2015 Marco Martin <mart@kde.org>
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

import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: root

    KL.ColumnView.fillWidth: true

    actions: [
        KC.Action {
            icon.name: "document-edit"
            text: "Main Action Text"
            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Action button in buttons page clicked")
        },
        KC.Action {
            icon.name: "go-previous"
            text: "Left Action Text"
            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Left action triggered")
        },
        KC.Action {
            text: "Action 1"
            icon.name: "go-next"
            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Action 1 clicked")
        },
        KC.Action {
            text: "Action 2"
            icon.name: "folder"
            enabled: false
            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Action 2 clicked")
        }
    ]

    ColumnLayout {
        spacing: Platform.Units.smallSpacing

        KC.SelectableLabel {
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: "This page is used to test multiple layers: it will cover all the columns"
        }

        QQC2.Button {
            text: "Push A New Layer"
            Layout.alignment: Qt.AlignHCenter
            onClicked: (root.KL.PageStack.pageStack as KC.PageRow).layers.push(Qt.resolvedUrl("LayersGallery.qml"));
        }
        QQC2.Button {
            text: "Pop A Layer"
            Layout.alignment: Qt.AlignHCenter
            onClicked: (root.KL.PageStack.pageStack as KC.PageRow).layers.pop();
        }
        QQC2.Button {
            text: "Toggle header"
            Layout.alignment: Qt.AlignHCenter
            onClicked: {
                if (root.globalToolBarStyle == KC.ApplicationHeaderStyle.None) {
                    root.globalToolBarStyle = KC.ApplicationHeaderStyle.ToolBar;
                }
                else {
                    root.globalToolBarStyle = KC.ApplicationHeaderStyle.None;
                }
            }
        }
    }
}

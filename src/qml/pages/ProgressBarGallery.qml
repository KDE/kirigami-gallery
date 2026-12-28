/*
 *   Copyright 2015 Marco Martin <mart@kde.org>
 *   Copyright 2022 ivan tkachenko <me@ratijas.tk>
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
            onTriggered: {
                (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Main action triggered");
            }
        },
        KC.Action {
            icon.name: "folder-sync"
            text: "Right Action Text"
            onTriggered: {
                (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Right action triggered")
            }
        }
    ]

    ColumnLayout {
        GridLayout {
            Layout.alignment: Qt.AlignHCenter
            Layout.fillWidth: true
            Layout.leftMargin: Platform.Units.gridUnit
            Layout.rightMargin: Platform.Units.gridUnit

            rowSpacing: Platform.Units.largeSpacing
            columns: 2

            QQC2.Label {
                text: "Determinate:"
                Layout.alignment: Qt.AlignRight
            }
            QQC2.ProgressBar {
                from: 0
                to: 100
                Layout.maximumWidth: Platform.Units.gridUnit * 10

                SequentialAnimation on value {
                    running: true
                    loops: Animation.Infinite

                    NumberAnimation {
                        from: 0
                        to: 100
                        duration: 8000
                        easing.type: Easing.Linear
                    }
                    PauseAnimation {
                        duration: 1000
                    }
                }
            }
            QQC2.Label {
                text: "Indeterminate:"
                Layout.alignment: Qt.AlignRight
            }
            QQC2.ProgressBar {
                from: 0
                to: 100
                indeterminate: true
                Layout.maximumWidth: Platform.Units.gridUnit * 10
            }
            QQC2.Label {
                text: "Busy indicator:"
                Layout.alignment: Qt.AlignRight
            }
            QQC2.BusyIndicator {

            }
            QQC2.Label {
                text: "Inactive indicator:"
                Layout.alignment: Qt.AlignRight
            }
            QQC2.BusyIndicator {
                running: false
            }
            QQC2.Label {
                text: "Custom size:"
                Layout.alignment: Qt.AlignRight
            }
            QQC2.BusyIndicator {
                Layout.minimumWidth: Platform.Units.iconSizes.enormous
                Layout.minimumHeight: width
            }
        }
    }
}

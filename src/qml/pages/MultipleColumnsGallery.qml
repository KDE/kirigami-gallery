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

    property int depth: 1

    KL.ColumnView.fillWidth: true

    title: "Page " + depth

    actions: [
        KC.Action {
            icon.name: "document-edit"
            text: "Main Action Text"

            KC.Action {
                text: "Sub Action 1"
                onTriggered: {
                    (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Sub Action 1 clicked");
                }
            }
            KC.Action {
                text: "Sub Action 2"
                onTriggered: {
                    (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Sub Action 2 clicked");
                }
            }
        },
        KC.Action {
            icon.name: "go-previous"
            text: "Left Action Text"
            onTriggered: {
                (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Left action triggered")
            }
            KC.Action {
                text: "Sub Action 1"
                onTriggered: {
                    (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Sub Action 1 clicked");
                }
            }
            KC.Action {
                text: "Sub Action 2"
                onTriggered: {
                    (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Sub Action 2 clicked");
                }
            }
        },
        KC.Action {
            icon.name: "go-next"
            text: "Right Action Text"
            onTriggered: {
                (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Right action triggered")
            }
            KC.Action {
                text: "Sub Action 1"
                onTriggered: {
                    (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Sub Action 1 clicked");
                }
            }
            KC.Action {
                text: "Sub Action 2"
                onTriggered: {
                    (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Sub Action 2 clicked");
                }
            }
        },
        KC.Action {
            text:"Action 1"
            icon.name: "bookmarks"
            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Action 1 clicked")
        },
        KC.Action {
            text:"Action 2"
            icon.name: "folder"
            enabled: false
            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Action 2 clicked")
        }
    ]

    ColumnLayout {
        width: root.width
        spacing: Platform.Units.smallSpacing

        KC.SelectableLabel {
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            text: "This page is used to test multiple columns: you can push and pop an arbitrary number of pages, each new page will have a random implicit width between 8 and 35 grid units.\nIf you enlarge the window enough, you can test how the application behaves with multiple columns."
        }
        Item {
            Layout.minimumWidth: Platform.Units.gridUnit *2
            Layout.minimumHeight: Layout.minimumWidth
        }
        QQC2.Switch {
            text: qsTr("Pin page")
            onCheckedChanged: root.KL.ColumnView.pinned = checked
        }
        QQC2.Button {
            text: "Push Another Page"
            Layout.alignment: Qt.AlignHCenter
            onClicked: (root.KL.PageStack.pageStack as KC.PageRow).push(Qt.resolvedUrl("MultipleColumnsGallery.qml"), {"depth": root.depth + 1});
        }
        QQC2.Button {
            text: "Push Two Pages"
            Layout.alignment: Qt.AlignHCenter
            onClicked: (root.KL.PageStack.pageStack as KC.PageRow).push([Qt.resolvedUrl("MultipleColumnsGallery.qml"), Qt.resolvedUrl("MultipleColumnsGallery.qml")], [{"depth": root.depth + 1}, {"depth": root.depth + 2}]);
        }
        QQC2.Button {
            enabled: root.depth > 1
            text: "Pop A Page"
            Layout.alignment: Qt.AlignHCenter
            onClicked: (root.KL.PageStack.pageStack as KC.PageRow).pop();
        }
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            QQC2.TextField {
                id: edit
                text: root.title
            }
            QQC2.Button {
                text: "Rename Page"
                onClicked: root.title = edit.text;
            }
        }
    }


}

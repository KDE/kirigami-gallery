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
        KG.SheetAction {
            id: yahaha

            page: root

            icon.name: sheetVisible() ? "dialog-cancel-symbolic" : "document-edit-symbolic"
            text: qsTr("Main Action Text")

            sheetComponent: KC.OverlaySheet {
                parent: root.QQC2.Overlay.overlay
                header: KC.Heading {
                    text: "Title"
                }
                footer: RowLayout {
                    spacing: Platform.Units.smallSpacing

                    QQC2.Label {
                        text: qsTr("Footer:")
                    }
                    QQC2.TextField {
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignCenter
                    }
                }
                ListView {
                    model: 100
                    implicitWidth: Platform.Units.gridUnit * 30
                    delegate: QQC2.ItemDelegate {
                        required property int index

                        width: ListView.view.width - ListView.view.leftMargin - ListView.view.rightMargin

                        text: qsTr("Item in sheet %n", "", index)
                    }
                }
            }
        }
    ]

    supportsRefreshing: true
    onRefreshingChanged: {
        if (refreshing) {
            refreshRequestTimer.running = true;
        } else {
            (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Example refreshing completed")
        }
    }

    background: Rectangle {
        color: Platform.Theme.backgroundColor
    }

    Component {
        id: delegateComponent
        Item {
            id: listItemRoot

            required property int index
            required property string title

            width: mainList.width - mainList.leftMargin - mainList.rightMargin
            height: listItem.implicitHeight

            QQC2.ItemDelegate {
                id: listItem
                width: listItemRoot.width
                contentItem: RowLayout {
                    KC.ListItemDragHandle {
                        listItem: listItem
                        listView: mainList
                        onMoveRequested: (oldIndex, newIndex) => {
                            console.log('!!!', oldIndex, newIndex)
                            listModel.move(oldIndex, newIndex, 1);
                        }
                        onDropped: (oldIndex, newIndex) => {
                            console.log(">>>", oldIndex, newIndex)
                        }
                    }

                    QQC2.Label {
                        Layout.fillWidth: true
                        text: listItemRoot.title
                    }

                    QQC2.Button {
                        icon.name: "document-decrypt"
                        display: QQC2.AbstractButton.Display.IconOnly
                        text: qsTr("Action 1")
                        onClicked: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(qsTr("%1: %2 clicked").arg(listItemRoot.title).arg(text))
                    }
                    QQC2.Button {
                        icon.name: "mail-reply-sender"
                        display: QQC2.AbstractButton.Display.IconOnly
                        text: qsTr("Action 2")
                        onClicked: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(qsTr("%1: %2 clicked").arg(listItemRoot.title).arg(text))
                    }
                }
            }
        }
    }
    ListView {
        id: mainList
        Timer {
            id: refreshRequestTimer
            interval: 3000
            onTriggered: {
                root.refreshing = false;
            }
        }
        model: ListModel {
            id: listModel

            Component.onCompleted: {
                for (let i = 0; i < 200; ++i) {
                    listModel.append({
                        title: qsTr("Item %1").arg(String(i)),
                        section: Math.floor(i / 10),
                    });
                }
            }
        }
        moveDisplaced: Transition {
            YAnimator {
                duration: Platform.Units.longDuration
                easing.type: Easing.InOutQuad
            }
        }
        delegate: delegateComponent
        section {
            property: "section"
            delegate: KC.ListSectionHeader {
                required property string section

                text: qsTr("Section %1").arg(parseInt(section) + 1)
                width: ListView.view.width - ListView.view.leftMargin - ListView.view.rightMargin
            }
        }
    }
}

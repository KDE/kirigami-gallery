/*
 *   Copyright 2016 Aleix Pol Gonzalez <aleixpol@kde.org>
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
import org.kde.kirigami.primitives as Primitives
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: root

    KL.ColumnView.fillWidth: true

    actions: [
        KC.Action {
            icon.name: "document-edit"
            icon.color: Platform.Theme.negativeTextColor
            text: "Main Action Text"
        },
        KC.Action {
            icon.name: "go-previous"
            icon.color: Platform.Theme.positiveTextColor
            enabled: false
            text: "Left Action Text"
            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Left action triggered")
        },
        KC.Action {
            icon.name: "go-next"
            icon.color: Platform.Theme.neutralTextColor
            text: "Right Action Text"
            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Right action triggered")
        },
        KC.Action {
            text:"Action for buttons"
            icon.name: "bookmarks"
            icon.color: Platform.Theme.activeTextColor
            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Action 1 clicked")
        },
        KC.Action {
            text:"Disabled Action"
            icon.name: "folder"
            enabled: false
        }
    ]

    header: QQC2.ToolBar {
        contentItem: KC.ActionToolBar {
            id: actionToolBar
            actions: [
                KC.Action {
                    id: textBesideAction
                    icon.name: "document-edit"
                    text: qsTr("Text Beside Icon")
                    checkable: true
                    checked: true
                    onCheckedChanged: {
                        if (checked) {
                            actionToolBar.display = QQC2.Button.TextBesideIcon;
                            textUnderAction.checked = false;
                            textOnlyAction.checked = false;
                            iconOnlyAction.checked = false;
                        }
                    }
                },
                KC.Action {
                    id: textUnderAction
                    icon.name: "document-edit"
                    text: qsTr("Text Under Icon")
                    checkable: true
                    checked: false
                    onCheckedChanged: {
                        if (checked) {
                            actionToolBar.display = QQC2.Button.TextUnderIcon;
                            textBesideAction.checked = false;
                            textOnlyAction.checked = false;
                            iconOnlyAction.checked = false;
                        }
                    }
                },
                KC.Action {
                    id: textOnlyAction
                    icon.name: "document-edit"
                    text: qsTr("Text Only")
                    checkable: true
                    checked: false
                    onCheckedChanged:  {
                        if (checked) {
                            actionToolBar.display = QQC2.Button.TextOnly;
                            textUnderAction.checked = false;
                            textBesideAction.checked = false;
                            iconOnlyAction.checked = false;
                        }
                    }
                },
                KC.Action {
                    id: iconOnlyAction
                    icon.name: "document-edit"
                    text: qsTr("Icon Only")
                    checkable: true
                    checked: false
                    onCheckedChanged:  {
                        if (checked) {
                            actionToolBar.display = QQC2.Button.IconOnly;
                            textUnderAction.checked = false;
                            textOnlyAction.checked = false;
                            textBesideAction.checked = false;
                        }
                    }
                },
                KC.Action {
                    icon.name: "document-edit"
                    text: "Action 5"
                    displayHint:  KL.DisplayHint.AlwaysHide
                },
                KC.Action {
                    icon.name: "document-edit"
                    text: "Action 6"
                    displayHint:  KL.DisplayHint.AlwaysHide
                },
                KC.Action {
                    icon.name: "document-edit"
                    text: "Action 7"
                    displayHint:  KL.DisplayHint.AlwaysHide
                }
            ]
        }
    }

    footer: Rectangle {
        color: Platform.Theme.backgroundColor
        height: Platform.Units.gridUnit * 3
        QQC2.TextField {
            topPadding: 0
            bottomPadding: 0
            leftPadding: Platform.Units.smallSpacing
            rightPadding: Platform.Units.smallSpacing
            anchors.fill: parent
        }
        Primitives.Separator {
            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
            }
        }
    }

    ColumnLayout {
        anchors.centerIn: parent
        QQC2.Dial {
            Layout.alignment: Qt.AlignHCenter
        }
        QQC2.SpinBox {
            editable: true
            Layout.alignment: Qt.AlignHCenter
        }
        QQC2.ComboBox {
            model: ["First", "Second", "Third"]
            Layout.alignment: Qt.AlignHCenter
        }
        QQC2.ComboBox {
            editable: true
            model: ["First", "Second", "Third"]
            Layout.alignment: Qt.AlignHCenter
        }
        QQC2.GroupBox {
            title: "Title"
            Layout.alignment: Qt.AlignHCenter

            ColumnLayout {
                id: options

                QQC2.RadioButton {
                    text: "First"
                    checked: true
                }
                QQC2.RadioButton {
                    text: "Second"
                    checked: false
                }
                QQC2.RadioButton {
                    text: "Third"
                    checked: false
                }
            }
        }
        QQC2.Label {
            Layout.alignment: Qt.AlignHCenter
            text: Platform.Settings.isMobile ? "We are in mobile device mode" : "We are not in mobile device mode"
        }
        QQC2.Label {
            Layout.alignment: Qt.AlignHCenter
            text: Platform.Settings.tabletMode ? "We are in tablet mode" : "We are not in tablet mode"
        }
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: Platform.Units.largeSpacing
            KC.UrlButton {
                id: urlButton
                property bool mirror: false
                text: "URL Button"
                url: "https://kde.org/"
                Layout.alignment: Qt.AlignVCenter
                LayoutMirroring.enabled: mirror
            }
            QQC2.Button {
                text: "Toggle URL Button mirroring"
                Layout.alignment: Qt.AlignVCenter
                onClicked: urlButton.mirror = !urlButton.mirror
            }
        }
        Column {
            Layout.alignment: Qt.AlignHCenter
            QQC2.ItemDelegate {
                width: 300
                text: "Delegate1"
            }
            QQC2.ItemDelegate {
                width: 300
                text: "Delegate2"
            }
            QQC2.CheckDelegate {
                width: 300
                text: "Delegate3"
            }
            QQC2.SwitchDelegate {
                width: 300
                text: "Delegate4"
            }
            QQC2.RadioDelegate {
                width: 300
                text: "Delegate5"
            }
        }
    }
}

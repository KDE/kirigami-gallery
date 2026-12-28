/*
 *   Copyright 2015 Marco Martin <mart@kde.org>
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

import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: page

    property int alignment: Qt.AlignLeft

    KL.ColumnView.fillWidth: true

    ColumnLayout {
        width: page.width
        spacing: Platform.Units.smallSpacing

        QQC2.Label {
            text: "Basic Actions and Alignment"
            elide: Text.ElideRight
            Layout.fillWidth: true
        }

        QQC2.GroupBox {
            Layout.fillWidth: true
            Layout.minimumWidth: 0

            KC.ActionToolBar {
                anchors.fill: parent
                alignment: page.alignment
                actions: [
                    KC.Action {
                        text: "Align Left"
                        icon.name: "align-horizontal-left"
                        onTriggered: page.alignment = Qt.AlignLeft
                    },
                    KC.Action {
                        text: "Align Center"
                        icon.name: "align-horizontal-center"
                        onTriggered: page.alignment = Qt.AlignHCenter
                    },
                    KC.Action { text: "Align Right"
                        icon.name: "align-horizontal-right"
                        onTriggered: page.alignment = Qt.AlignRight
                    }
                ]
            }
        }

        QQC2.Label {
            text: "Display Hints"
            elide: Text.ElideRight
            Layout.fillWidth: true
        }

        QQC2.GroupBox {
            Layout.fillWidth: true
            Layout.minimumWidth: 0

            KC.ActionToolBar {
                anchors.fill: parent
                alignment: page.alignment
                actions: [
                    KC.Action {
                        text: "IconOnly"
                        icon.name: "view-list-icons"
                        displayHint: KL.DisplayHint.IconOnly
                    },
                    KC.Action {
                        text: "KeepVisible"
                        icon.name: "view-visible"
                        displayHint: KL.DisplayHint.KeepVisible
                    },
                    KC.Action {
                        text: "HideChildIndicator"
                        icon.name: "overflow-menu"
                        displayHint: KL.DisplayHint.HideChildIndicator

                        KC.Action {
                            text: "Child Action"
                        }
                    },
                    KC.Action {
                        text: "AlwaysHide"
                        icon.name: "password-show-off"
                        displayHint: KL.DisplayHint.AlwaysHide
                    }
                ]
            }
        }

        QQC2.Label {
            text: "Custom Display Component"
            elide: Text.ElideRight
            Layout.fillWidth: true
        }

        QQC2.GroupBox {
            Layout.fillWidth: true
            Layout.minimumWidth: 0

            KC.ActionToolBar {
                anchors.fill: parent
                alignment: page.alignment
                actions: [
                    KC.Action {
                        id: customAction
                        text: "Custom Component"
                        icon.name: "search"
                        displayComponent: KC.SearchField { }
                    },
                    KC.Action {
                        text: "Add IconOnly Hint"
                        icon.name: "list-add"
                        onTriggered: customAction.displayHint |= KL.DisplayHint.IconOnly
                    },
                    KC.Action {
                        text: "Remove IconOnly Hint"
                        icon.name: "list-remove"
                        onTriggered: customAction.displayHint ^= KL.DisplayHint.IconOnly
                    }
                ]
            }
        }

        QQC2.Label {
            text: "All Custom Components and Layouts"
            elide: Text.ElideRight
            Layout.fillWidth: true
        }

        QQC2.GroupBox {
            Layout.fillWidth: true
            Layout.minimumWidth: 0

            KC.ActionToolBar {
                anchors.fill: parent
                alignment: page.alignment
                actions: [
                    KC.Action {
                        id: kirigamiAction
                        text: "Action 1"
                        displayComponent: QQC2.Button {
                            text: kirigamiAction.text
                        }
                    },
                    KC.Action {
                        text: "Action 2"
                        displayComponent: QQC2.TextField {
                            placeholderText: kirigamiAction.text
                            Layout.fillWidth: true
                            Layout.maximumWidth: 350
                        }
                    },
                    KC.Action {
                        text: "Action 3"
                        displayComponent: QQC2.SpinBox { }
                    },
                    KC.Action {
                        text: "Action 4"
                        displayComponent: QQC2.RangeSlider {
                            Layout.fillWidth: true
                        }
                    }
                ]
            }
        }
    }
}


/*
 *   Copyright 2022 Felipe Kinoshita <kinofhek@gmail.com>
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
import QtQuick.Layouts

import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: page

    KL.ColumnView.fillWidth: true

    ColumnLayout {
        width: page.width
        spacing: Platform.Units.smallSpacing

        KL.FormLayout {
            Layout.fillWidth: true

            Item {
                KL.FormData.label: qsTr("Closable Chips")
                KL.FormData.isSection: true
            }

            Flow {
                Layout.fillWidth: true
                Layout.bottomMargin: Platform.Units.gridUnit

                spacing: Platform.Units.largeSpacing

                Repeater {
                    model: ListModel {
                        id: closableChips

                        ListElement { text: "One"}
                        ListElement { text: "Two"}
                        ListElement { text: "Three"}
                        ListElement { text: "Four"}
                        ListElement { text: "Five"}
                    }

                    KC.Chip {
                        required property int index
                        required property string modelData

                        text: modelData

                        onRemoved: closableChips.remove(index)
                    }
                }
            }

            Item {
                KL.FormData.label: qsTr("Informative Chips")
                KL.FormData.isSection: true
            }

            Flow {
                Layout.fillWidth: true
                Layout.bottomMargin: Platform.Units.gridUnit

                spacing: Platform.Units.largeSpacing

                Repeater {
                    model: ListModel {
                        id: informativeChips

                        ListElement { text: "Info One"}
                        ListElement { text: "Another Info"}
                        ListElement { text: "Info Two"}
                        ListElement { text: "Short"}
                        ListElement { text: "Info Three"}
                        ListElement { text: "Very Long Information Four"}
                        ListElement { text: "Info Five"}
                        ListElement { text: "Medium Info Six"}
                    }

                    KC.Chip {
                        required property string modelData

                        checked: false
                        checkable: false

                        text: modelData

                        closable: false
                        interactive: false
                    }
                }
            }

            Item {
                KL.FormData.label: qsTr("Checkable Chips")
                KL.FormData.isSection: true
            }

            Flow {
                Layout.fillWidth: true
                spacing: Platform.Units.largeSpacing

                Repeater {
                    model: ListModel {
                        id: checkableChips

                        ListElement { text: "Option One"}
                        ListElement { text: "Option Two"}
                        ListElement { text: "Another Option"}
                        ListElement { text: "The Longest Option"}
                        ListElement { text: "Option Three"}
                    }

                    KC.Chip {
                        required property string modelData

                        text: modelData

                        closable: false
                    }
                }
            }
        }
    }
}


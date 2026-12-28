/*
 *  SPDX-FileCopyrightText: 2018 Marco Martin <mart@kde.org>
 *  SPDX-FileCopyrightText: 2024 ivan tkachenko <me@ratijas.tk>
 *
 *  SPDX-License-Identifier: LGPL-2.0-or-later
 */

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts

import org.kde.kirigami.primitives as Primitives
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: root

    KL.ColumnView.fillWidth: true

    ColumnLayout {

        KL.FormLayout {
            id: layout
            Layout.fillWidth: true

            twinFormLayouts: layout2
            QQC2.TextField {
                KL.FormData.label: "Label:"
            }
            QQC2.TextField {
            }
            QQC2.TextField {
                KL.FormData.label:"Lo&nger label:"
            }
            Primitives.Separator {
                KL.FormData.isSection: true
            }
            QQC2.TextField {
                KL.FormData.label: "After separator:"
            }
            QQC2.ComboBox {
                KL.FormData.label: "Combo:"
                model: ["First", "Second", "Third"]
            }
            QQC2.CheckBox {
                checked: true
                text: "Option"
            }
            Primitives.Separator {
                KL.FormData.isSection: true
                KL.FormData.label: "Section title"
            }
            QQC2.TextField {
                KL.FormData.label: "Label:"
            }
            Item {
                KL.FormData.isSection: true
            }
            QQC2.TextField {
                KL.FormData.label: "Section without line:"
            }
            QQC2.Button {
                text: qsTr("Expanding Button")
                Layout.fillWidth: true
            }
            Item {
                KL.FormData.isSection: true
                KL.FormData.label: "Section with title without line"
            }
            QQC2.TextField {
                KL.FormData.label: "Title:"
            }
            ColumnLayout {
                Layout.rowSpan: 3
                KL.FormData.label: "Label for radios:"
                KL.FormData.buddyFor: firstRadio
                QQC2.RadioButton {
                    id: firstRadio
                    checked: true
                    text: "One"
                }
                QQC2.RadioButton {
                    text: "Two"
                }
                QQC2.RadioButton {
                    text: "Three"
                }
            }
            QQC2.Button {
                text: item ? "Remove Field" : "Add Field"
                property QQC2.TextField item
                onClicked: {
                    if (item) {
                        item.destroy();
                    } else {
                        item = dyncomponent.createObject(layout);
                    }
                }
                Component {
                    id: dyncomponent
                    QQC2.TextField {
                        KL.FormData.label: "Generated Title:"
                    }
                }
            }
        }
        KL.FormLayout {
            id: layout2
            Layout.fillWidth: true
            twinFormLayouts: layout
            QQC2.TextField {
                KL.FormData.label: qsTr("Twin Layout:")
            }
        }
    }
}

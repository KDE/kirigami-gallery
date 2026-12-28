/*
 *   Copyright 2015 Marco Martin <mart@kde.org>
 *   Copyright 2022,2024 ivan tkachenko <me@ratijas.tk>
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
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: page

    KL.ColumnView.fillWidth: true

    QQC2.Dialog {
        id: checkListDialog
        modal: true
        implicitWidth: Platform.Units.gridUnit * 16
        implicitHeight: Platform.Units.gridUnit * 16
        standardButtons: QQC2.Dialog.Close
        title: KI18n.i18nc("@title", "Checkable List Items")

        contentItem: QQC2.ScrollView {
            ListView {
                clip: true
                model: 20
                delegate: QQC2.CheckDelegate {
                    required property int index

                    width: ListView.view.width - ListView.view.leftMargin - ListView.view.rightMargin
                    text: KI18n.i18nc("@option", "Delegate %1", index + 1)
                }
            }
        }
    }

    QQC2.Dialog {
        id: radioListDialog
        modal: true
        implicitWidth: Platform.Units.gridUnit * 16
        implicitHeight: Platform.Units.gridUnit * 16
        standardButtons: QQC2.Dialog.Close
        title: KI18n.i18nc("@title", "Radio List Items")

        contentItem: QQC2.ScrollView {
            ListView {
                clip: true
                model: 20
                delegate: QQC2.RadioDelegate {
                    required property int index

                    width: ListView.view.width - ListView.view.leftMargin - ListView.view.rightMargin
                    text: KI18n.i18nc("@option", "Delegate %1", index + 1)
                }
            }
        }
    }

    QQC2.Dialog {
        id: switchListDialog
        modal: true
        implicitWidth: Platform.Units.gridUnit * 16
        implicitHeight: Platform.Units.gridUnit * 16
        standardButtons: QQC2.Dialog.Close
        title: KI18n.i18nc("@title", "Radio List Items")

        contentItem: QQC2.ScrollView {
            ListView {
                clip: true
                model: 20
                delegate: QQC2.SwitchDelegate {
                    required property int index

                    width: ListView.view.width - ListView.view.leftMargin - ListView.view.rightMargin
                    text: KI18n.i18nc("@option", "Delegate %1", index + 1)
                }
            }
        }
    }

    KL.FormLayout {
        Item {
            KL.FormData.label: KI18n.i18nc("@title", "Checkboxes")
            KL.FormData.isSection: true
        }
        QQC2.CheckBox {
            text: KI18n.i18nc("@option", "Item selected")
            checked: true
        }
        QQC2.CheckBox {
            text: KI18n.i18nc("@option", "Item not selected")
            checked: false
        }
        QQC2.Button {
            text: KI18n.i18nc("@option", "Checkable List View")
            onClicked: checkListDialog.open()
        }

        Primitives.Separator {
            KL.FormData.isSection: true
            KL.FormData.label: KI18n.i18nc("@title", "Radio buttons")
        }
        QQC2.RadioButton {
            text: KI18n.i18nc("@option", "Item selected")
            checked: true
        }
        QQC2.RadioButton {
            text: KI18n.i18nc("@option", "Item not selected")
            checked: false
        }
        QQC2.Button {
            text: KI18n.i18nc("@option", "Radio List View")
            onClicked: radioListDialog.open()
        }

        Primitives.Separator {
            KL.FormData.isSection: true
            KL.FormData.label: KI18n.i18nc("@title", "Switches")
        }
        QQC2.Switch {
            text: KI18n.i18nc("@option", "Item selected")
            checked: true
        }
        QQC2.Switch {
            text: KI18n.i18nc("@option", "Item not selected")
            checked: false
        }
        QQC2.Button {
            text: KI18n.i18nc("@option", "Switch List View")
            onClicked: switchListDialog.open()
        }
    }
}

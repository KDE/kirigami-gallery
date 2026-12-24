/*
 *  SPDX-FileCopyrightText: 2026 James Graham <james.h.graham@protonmail.com>
 *
 *  SPDX-License-Identifier: LGPL-2.1-only OR LGPL-3.0-only OR LicenseRef-KDE-Accepted-LGPL
 */

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts

import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.dialogs as KD

import "components" as KGC

KC.ScrollablePage {
    id: page

    title: "Date and Time Pickers"

    actions: KGC.InfoSheetAction {
        page: page
        component: "DateTimePickersGallery"
    }

    ColumnLayout {
        KC.TimePicker {
            Layout.alignment: Qt.AlignHCenter
        }
        QQC2.Button {
            Layout.alignment: Qt.AlignHCenter
            text: qsTr("Time picker dialog")
            icon.name: "view-calendar-day-symbolic"
            onClicked: (timePickerDialog.createObject(QQC2.Overlay.overlay)as QQC2.Dialog).open()
        }
        KC.DatePicker {
            Layout.alignment: Qt.AlignHCenter
        }
        QQC2.Button {
            Layout.alignment: Qt.AlignHCenter
            text: qsTr("Date picker dialog")
            icon.name: "view-calendar-day-symbolic"
            onClicked: (datePickerDialog.createObject(QQC2.Overlay.overlay)as QQC2.Dialog).open()
        }
    }

    Component {
        id: timePickerDialog
        QQC2.Dialog {
            padding: Platform.Units.largeSpacing
            standardButtons: QQC2.Dialog.Ok | QQC2.Dialog.Cancel
            onAccepted: (page.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(picker.time)
            KC.TimePicker {
                id: picker
                width: parent.width
            }
        }
    }
    Component {
        id: datePickerDialog
        QQC2.Dialog {
            padding: Platform.Units.largeSpacing
            standardButtons: QQC2.Dialog.Ok | QQC2.Dialog.Cancel
            onAccepted: (page.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(picker.currentDate)
            KC.DatePicker {
                id: picker
            }
        }
    }
}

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
            icon.name: "folder-sync"
            text: "Left Action Text"
            onTriggered: {
                (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Left action triggered")
            }
        },
        KC.Action {
            icon.name: "configure"
            text: "Right Action Text"
            onTriggered: {
                (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification("Right action triggered")
            }
        }
    ]

    KL.FormLayout {
        id: formLayout
        QQC2.Slider {
            KL.FormData.label: "Normal Slider:"
            id: normalSlider
            Layout.minimumWidth: Platform.Units.gridUnit * 15
            value: 1
            to: 5.0
        }
        QQC2.Slider {
            id: disabledSlider
            KL.FormData.label: "Disabled Slider:"
            enabled: false
            Layout.minimumWidth: Platform.Units.gridUnit * 15
            value: 2
            to: 5.0
        }
        QQC2.Slider {
            KL.FormData.label: "Slider with tickmarks:"
            id: tickmarkSlider
            Layout.minimumWidth: Platform.Units.gridUnit * 15
            to: 5.0
            stepSize: 1.0
            value: 3
        }
        QQC2.RangeSlider {
            KL.FormData.label: "Range Slider:"
            id: normalRangeSlider
            Layout.minimumWidth: Platform.Units.gridUnit * 15
            to: 5.0
            first.value: 0
            second.value: 4
        }
        RowLayout {
            KL.FormData.label: "Vertical Sliders:"
            KL.FormData.labelAlignment: Qt.AlignTop
            Layout.preferredWidth: normalSlider.width

            QQC2.Slider {
                id: verticalNormalSlider
                Layout.minimumWidth: 2
                Layout.minimumHeight: Platform.Units.gridUnit * 10
                Layout.fillHeight: true
                value: 2
                to: 5.0
                orientation: Qt.Vertical
            }
            Item { Layout.fillWidth: true }
            QQC2.Slider {
                Layout.minimumWidth: 2
                Layout.minimumHeight: Platform.Units.gridUnit * 10
                Layout.fillHeight: true
                value: 3
                to: 5.0
                stepSize: 1.0
                orientation: Qt.Vertical
            }
            Item { Layout.fillWidth: true }
            QQC2.RangeSlider {
                Layout.minimumWidth: 2
                Layout.minimumHeight: Platform.Units.gridUnit * 10
                Layout.fillHeight: true
                to: 5.0
                first.value: 0
                second.value: 4
                orientation: Qt.Vertical
            }
        }
    }
}

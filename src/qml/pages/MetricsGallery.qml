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
import QtQuick.Window

import org.kde.ki18n
import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryPage {
    id: root

    KL.ColumnView.fillWidth: true

    GridLayout {
        id: themetest
        columns: 2
        anchors.margins: Platform.Units.gridUnit / 2

        FontMetrics {
            id: fontMetrics
        }

        KC.Heading {
            id: h1
            text: KI18n.i18nc("@title", "Heading 1")
            Layout.columnSpan: 2
            level: 1
        }
        KC.SelectableLabel {
            text: KI18n.i18nc("@label", "%1 points", h1.font.pointSize)
            Layout.columnSpan: 2
        }
        KC.Heading {
            id: h2
            text: KI18n.i18nc("@title", "Heading 2")
            Layout.columnSpan: 2
            level: 2
        }
        KC.SelectableLabel {
            text: KI18n.i18nc("@label", "%1 points", h2.font.pointSize)
            Layout.columnSpan: 2
        }
        KC.Heading {
            id: h3
            text: KI18n.i18nc("@title", "Heading 3")
            Layout.columnSpan: 2
            level: 3
        }
        KC.SelectableLabel {
            text: KI18n.i18nc("@label", "%1 points", h3.font.pointSize)
            Layout.columnSpan: 2
        }
        KC.Heading {
            id: h4
            text: KI18n.i18nc("@title", "Heading 4")
            Layout.columnSpan: 2
            level: 4
        }
        KC.SelectableLabel {
            text: KI18n.i18nc("@label", "%1 points", h4.font.pointSize)
            Layout.columnSpan: 2
        }
        KC.Heading {
            text: KI18n.i18nc("@title", "Font Metrics")
            level: 2
            Layout.columnSpan: 2
        }

        QQC2.Label {
            text: KI18n.i18nc("@label", "FontMetrics pointSize:")
        }
        KC.SelectableLabel {
            text: fontMetrics.font.pointSize
        }

        QQC2.Label {
            text: KI18n.i18nc("@label", "FontMetrics pixelSize:")
        }
        KC.SelectableLabel {
            text: Number(fontMetrics.font.pixelSize).toFixed(2)
        }

        QQC2.Label {
            text: KI18n.i18nc("@label", "Height of default font:")
        }
        KC.SelectableLabel {
            text: Number(font.pixelSize / Screen.pixelDensity).toFixed(2) + "mm"
        }


        KC.Heading {
            text: KI18n.i18nc("@title", "Screen")
            Layout.columnSpan: 2
            level: 2
        }

        QQC2.Label {
            text: KI18n.i18nc("@label", "Geometry (pixels):")
        }
        KC.SelectableLabel {
            text: root.width + "x" + root.height
        }

        QQC2.Label {
            text: KI18n.i18nc("@label", "Geometry (gridUnits):")
        }
        KC.SelectableLabel {
            text: Math.round(root.width / Platform.Units.gridUnit) + "x" + Math.round(root.height / Platform.Units.gridUnit)
        }

        QQC2.Label {
            text: KI18n.i18nc("@label", "Units.gridUnit:")
        }
        KC.SelectableLabel {
            text: Platform.Units.gridUnit
        }

        QQC2.Label {
            text: KI18n.i18nc("@label", "Screen.devicePixelRatio:")
        }
        KC.SelectableLabel {
            text: Screen.devicePixelRatio
        }

        KC.Heading {
            text: KI18n.i18nc("@title", "Sizes")
            Layout.columnSpan: 2
            level: 2
        }

        QQC2.Label {
            text: KI18n.i18nc("@label", "Pixel density:")
        }
        KC.SelectableLabel {
            text: Number(Screen.pixelDensity).toFixed(2)
        }

        QQC2.Label {
            text: KI18n.i18nc("@label", "2cm x 2cm square:")
        }
        Rectangle {
            implicitWidth: Math.round(Screen.pixelDensity * 20)
            implicitHeight: Math.round(Screen.pixelDensity * 20)
            color: "black"
        }

        QQC2.Label {
            Layout.columnSpan: 2
            Layout.fillHeight: true
        }
    }
}

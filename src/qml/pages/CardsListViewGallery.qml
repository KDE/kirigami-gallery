/*
 *   Copyright 2018 Marco Martin <mart@kde.org>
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

import org.kde.ki18n
import org.kde.kirigami.platform as Platform
import org.kde.kirigami.primitives as Primitives
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: root

    KL.ColumnView.fillWidth: true

    Platform.Theme.colorSet: Platform.Theme.Window
    Platform.Theme.inherit: false

    KC.CardsListView {
        id: view
        model: 100
        delegate: KC.AbstractCard {
            id: delegate

            required property int index

            contentItem: GridLayout {
                id: delegateLayout
                rowSpacing: Platform.Units.largeSpacing
                columnSpacing: Platform.Units.largeSpacing
                columns: width > Platform.Units.gridUnit * 20 ? 4 : 2
                Primitives.Icon {
                    source: "applications-graphics"
                    Layout.fillHeight: true
                    Layout.maximumHeight: Platform.Units.iconSizes.huge
                    Layout.preferredWidth: height
                }
                ColumnLayout {
                    KC.Heading {
                        level: 2
                        text: KI18n.i18nc("@title", "Product ") + delegate.index
                    }
                    Primitives.Separator {
                        Layout.fillWidth: true
                    }
                    KC.SelectableLabel {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        text: KI18n.i18nc("@label", "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam id risus id augue euismod accumsan.")
                    }
                }
                QQC2.Button {
                    Layout.alignment: Qt.AlignRight|Qt.AlignVCenter
                    Layout.columnSpan: 2
                    text: KI18n.i18nc("@button", "Install")
                    onClicked: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@info", "Install for Product %1 clicked", delegate.index));
                }
            }
        }
    }
}

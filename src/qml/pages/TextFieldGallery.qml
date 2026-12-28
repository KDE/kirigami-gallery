/*
 *  SPDX-FileCopyrightText: 2015 Marco Martin <mart@kde.org>
 *  SPDX-FileCopyrightText: 2023 ivan tkachenko <me@ratijas.tk>
 *
 *  SPDX-License-Identifier: LGPL-2.0-or-later
 */

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts

import org.kde.ki18n
import org.kde.kirigami as Kirigami
import org.kde.kirigami.platform as Platform
import org.kde.kirigami.primitives as Primitives
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: root

    KL.ColumnView.fillWidth: true

    ColumnLayout {
        anchors.fill: parent
        spacing: Platform.Units.largeSpacing

        KL.FormLayout {
            Layout.fillWidth: true

            QQC2.TextField {
                placeholderText: KI18n.i18nc("@label", "Search…")
                KL.FormData.label: KI18n.i18nc("@info", "Placeholder text:")
            }
            QQC2.TextField {
                text: KI18n.i18nc("@info", "Read-only")
                readOnly: true
                KL.FormData.label: KI18n.i18nc("@label", "Read-only:")
            }
            QQC2.TextField {
                text: "Disabled"
                enabled: false
                KL.FormData.label: KI18n.i18nc("@label", "Disabled field:")
            }
            KC.PasswordField {
                KL.FormData.label: KI18n.i18nc("@label", "Password:")
            }
            KC.SearchField {
                KL.FormData.label: KI18n.i18nc("@label", "Search:")
            }
            QQC2.TextField {
                inputMask: "99999999"
                inputMethodHints: Qt.ImhDigitsOnly
                KL.FormData.label: KI18n.i18nc("@label", "Numbers:")
            }
            Primitives.Separator {
                KL.FormData.label: KI18n.i18nc("@title", "Text area")
                KL.FormData.isSection: true
            }
            QQC2.CheckBox {
                id: spellcheckCheckBox
                text: KI18n.i18nc("@option:check", "Spell Check")
                checked: field.Kirigami.SpellCheck.enabled
                onToggled: {
                    field.Kirigami.SpellCheck.enabled = checked;
                }
            }
        }

        QQC2.TextArea {
            id: field
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.minimumWidth: Platform.Units.gridUnit * 12
            Layout.minimumHeight: Platform.Units.gridUnit * 12
            text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent eu nisl ac nibh malesuada pretium ut sit amet libero. Nulla libero arcu, pharetra a dignissim nec, iaculis sit amet metus. Suspendisse quis justo efficitur, pharetra dui maximus, aliquam dolor. Vestibulum vel imperdiet turpis. Mauris ut leo mauris. Praesent ut libero sollicitudin, tincidunt nisi a, efficitur erat. Curabitur lacinia leo et tempor aliquam."
            wrapMode: TextEdit.Wrap
        }
    }
}

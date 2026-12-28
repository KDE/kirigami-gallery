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

import org.kde.ki18n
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
                KL.FormData.label: KI18n.i18nc("@label", "Label:")
            }
            QQC2.TextField {
            }
            QQC2.TextField {
                KL.FormData.label: KI18n.i18nc("@label", "Lo&nger label:")
            }
            Primitives.Separator {
                KL.FormData.isSection: true
            }
            QQC2.TextField {
                KL.FormData.label: KI18n.i18nc("@label", "After separator:")
            }
            QQC2.ComboBox {
                KL.FormData.label: KI18n.i18nc("@label", "Combo:")
                model: [KI18n.i18nc("@option", "First"), KI18n.i18nc("@option", "Second"), KI18n.i18nc("@option", "Third")]
            }
            QQC2.CheckBox {
                checked: true
                text: KI18n.i18nc("@option", "Option")
            }
            Primitives.Separator {
                KL.FormData.isSection: true
                KL.FormData.label: KI18n.i18nc("@title", "Section title")
            }
            QQC2.TextField {
                KL.FormData.label: KI18n.i18nc("@label", "Label:")
            }
            Item {
                KL.FormData.isSection: true
            }
            QQC2.TextField {
                KL.FormData.label: KI18n.i18nc("@label", "Section without line:")
            }
            QQC2.Button {
                text: KI18n.i18nc("@action", "Expanding Button")
                Layout.fillWidth: true
            }
            Item {
                KL.FormData.isSection: true
                KL.FormData.label: KI18n.i18nc("@title", "Section with title without line")
            }
            QQC2.TextField {
                KL.FormData.label: KI18n.i18nc("@label", "Title:")
            }
            ColumnLayout {
                Layout.rowSpan: 3
                KL.FormData.label: KI18n.i18nc("@label", "Label for radios:")
                KL.FormData.buddyFor: firstRadio
                QQC2.RadioButton {
                    id: firstRadio
                    checked: true
                    text: KI18n.i18nc("@option", "One")
                }
                QQC2.RadioButton {
                    text: KI18n.i18nc("@option", "Two")
                }
                QQC2.RadioButton {
                    text: KI18n.i18nc("@option", "Three")
                }
            }
            QQC2.Button {
                text: item ? KI18n.i18nc("@action", "Remove Field") : KI18n.i18nc("@action", "Add Field")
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
                        KL.FormData.label: KI18n.i18nc("@label", "Generated Title:")
                    }
                }
            }
        }
        KL.FormLayout {
            id: layout2
            Layout.fillWidth: true
            twinFormLayouts: layout
            QQC2.TextField {
                KL.FormData.label: KI18n.i18nc("@label", "Twin Layout:")
            }
        }
    }
}

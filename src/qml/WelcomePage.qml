/*
 *  SPDX-FileCopyrightText: 2026 James Graham <james.h.graham@protonmail.com>
 *
 *  SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

import org.kde.ki18n
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

KC.Page {
    id: root

    KL.ColumnView.fillWidth: true

    KC.PlaceholderMessage {
        anchors.centerIn: parent
        text: KI18n.i18nc("@title", "Welcome to Kirigami Gallery")
        explanation: KI18n.i18nc("@info", "Select a page to proceed")
    }
}

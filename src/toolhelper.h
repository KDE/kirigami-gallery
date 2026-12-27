/*
 *   SPDX-FileCopyrightText: 2026 James Graham <james.h.graham@protonmail,com>
 *
 *   SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

#pragma once

#include <QObject>
#include <qqmlintegration.h>

class ToolHelper : public QObject
{
    Q_OBJECT
    QML_ELEMENT

public:
    ToolHelper(QObject *parent = nullptr);

    Q_INVOKABLE void setLayoutDirection(Qt::LayoutDirection direction);
};

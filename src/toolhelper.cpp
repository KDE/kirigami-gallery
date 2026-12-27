/*
 *   SPDX-FileCopyrightText: 2026 James Graham <james.h.graham@protonmail,com>
 *
 *   SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

#include "toolhelper.h"

#include <QGuiApplication>

ToolHelper::ToolHelper(QObject *parent)
    : QObject(parent)
{
}

void ToolHelper::setLayoutDirection(Qt::LayoutDirection direction)
{
    QGuiApplication::setLayoutDirection(direction);
}

#include "moc_toolhelper.cpp"

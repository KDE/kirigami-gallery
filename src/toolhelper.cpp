/*
 *   SPDX-FileCopyrightText: 2026 James Graham <james.h.graham@protonmail,com>
 *
 *   SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

#include "toolhelper.h"

#include <KColorSchemeManager>
#include <KLocalizedString>

#include <QGuiApplication>
#include <QQmlContext>
#include <qqml.h>

using namespace Qt::Literals::StringLiterals;

ToolHelper::ToolHelper(QObject *parent)
    : QObject(parent)
{
}

void ToolHelper::setLayoutDirection(Qt::LayoutDirection direction)
{
    QGuiApplication::setLayoutDirection(direction);
}

QAbstractItemModel *ToolHelper::colorSchemeModel() const
{
    return KColorSchemeManager::instance()->model();
}

void ToolHelper::applyColorScheme(int idx)
{
    KColorSchemeManager::instance()->activateScheme(KColorSchemeManager::instance()->model()->index(idx, 0));
}

int ToolHelper::indexForCurrentColorScheme()
{
    return KColorSchemeManager::instance()->indexForSchemeId(KColorSchemeManager::instance()->activeSchemeId()).row();
}

QString ToolHelper::idForObject(QObject *object) const
{
    if (object == nullptr) {
        return i18nc("As in no item in QML has active focus", "No active focus item");
    }
    const void *address = std::to_address(object);
    std::stringstream ss;
    ss << address;
    std::string name = ss.str();
    return u"%1 - %2"_s.arg(QString::fromStdString(name), object->metaObject()->className());
}

#include "moc_toolhelper.cpp"

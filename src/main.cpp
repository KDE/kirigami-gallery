/*
 *   Copyright 2017 Marco Martin <mart@kde.org>
 *
 *   This program is free software; you can redistribute it and/or modify
 *   it under the terms of the GNU Library General Public License as
 *   published by the Free Software Foundation; either version 2, or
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

#include "version.h"
#include <KAboutData>
#include <KLocalizedQmlContext>
#include <KLocalizedString>
#include <QColor>
#include <QIcon>
#include <QQmlApplicationEngine>
#include <QQuickStyle>
#include <QUrl>

#ifdef Q_OS_ANDROID
#include <QGuiApplication>

// WindowManager.LayoutParams
#define FLAG_TRANSLUCENT_STATUS 0x04000000
#define FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS 0x80000000
// View
#define SYSTEM_UI_FLAG_LIGHT_STATUS_BAR 0x00002000

#else
#include <QApplication>
#endif

using namespace Qt::Literals::StringLiterals;

static const auto INITIAL_STYLE = QQuickStyle::name();

Q_DECL_EXPORT int main(int argc, char *argv[])
{
    KLocalizedString::setApplicationDomain("kirigami-gallery"_ba);

    QGuiApplication::setApplicationDisplayName(u"Kirigami Gallery"_s);
    QGuiApplication::setDesktopFileName(u"org.kde.kirigami2.gallery"_s);

// The desktop QQC2 style needs it to be a QApplication
#ifdef Q_OS_ANDROID
    QGuiApplication app(argc, argv);
#else
    QApplication app(argc, argv);
    QApplication::setWindowIcon(QIcon::fromTheme("kirigami-gallery"_L1));
#endif

    bool handledByQPT = INITIAL_STYLE != QQuickStyle::name();
    if (qEnvironmentVariableIsEmpty("QT_QUICK_CONTROLS_STYLE") && !handledByQPT) {
#ifdef Q_OS_ANDROID
        QQuickStyle::setStyle(QStringLiteral("Material"));
#else
        QQuickStyle::setStyle("org.kde.desktop"_L1);
#endif
    }

    KAboutData aboutData(u"Kirigami Gallery"_s,
                         xi18nc("@title", "<application>Kirigami Gallery</application>"),
                         QStringLiteral(KIRIGAMIGALLERY_VERSION_STRING),
                         i18nc("@title", "Gallery of Kirigami components."),
                         KAboutLicense::LGPL,
                         i18nc("@info:credit", "(c) 2013-%1 KDE Contributors", QString::number(QDate::currentDate().year())),
                         QString(),
                         "https://apps.kde.org/it/kirigami2.gallery/"_L1);
    aboutData.setOrganizationDomain("kde.org"_ba);
    aboutData.setProductName("kirigamigallery"_ba);
    aboutData.addAuthor(i18nc("@info:credit", "Marco Martin"),
                        i18nc("@info:credit", "Developer"),
                        {},
                        "https://notmart.org"_L1,
                        QUrl("https://notmart.org/notmart.png"_L1));
    KAboutData::setApplicationData(aboutData);

    QQmlApplicationEngine engine;
    KLocalization::setupLocalizedContext(&engine);

    engine.loadFromModule("org.kde.kirigami2.gallery", "Main");
    if (engine.rootObjects().isEmpty()) {
        return -1;
    }

    return app.exec();
}

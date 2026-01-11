#pragma once

#include <QQmlEngine>
#include <memory>

class StoryBookPaths;

namespace QmlTools {

class Context {
public:
    Context(QQmlEngine *engine);

    Context& setStoryBookFolder(const QString &path);
    Context& setComponentsFolder(const QString &path);

private:
    QQmlEngine *m_engine;
    StoryBookPaths *m_storyBookPaths = nullptr;

    void maybeCreateStoryBookPaths();
};

}  // namespace QmlTools

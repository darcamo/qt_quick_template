#include "Context.h"
#include "StoryBookPaths.h"

namespace QmlTools {

Context::Context(QQmlEngine *engine) : m_engine(engine) {
    if(m_engine == nullptr) {
        throw std::runtime_error("QmlTools::Context must be initialized with a valid QQmlEngine.");
    }
}

void Context::maybeCreateStoryBookPaths() {
    if(m_storyBookPaths != nullptr) {
        return;
    }
    m_storyBookPaths = StoryBookPaths::create(m_engine, nullptr);
}

Context &Context::setStoryBookFolder(const QString &path) {
    maybeCreateStoryBookPaths();
    m_storyBookPaths->setStoryBookFolder(path);
    return *this;
}

Context &Context::setComponentsFolder(const QString &path) {
    maybeCreateStoryBookPaths();
    m_storyBookPaths->setComponentsFolder(path);
    return *this;
}

}  // namespace QmlTools

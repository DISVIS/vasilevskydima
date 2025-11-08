import clips

def create_expert_system():
    env = clips.Environment()

    rules = """
    (deftemplate project-type
       (slot name (type STRING))
       (slot description (type STRING)))

    (deftemplate role
       (slot name (type STRING))
       (slot responsibility (type STRING)))

    (defrule assign-role-to-project
       ?p <- (project-type (name ?pname))
       ?r <- (role (name ?rname))
       =>
       (if (or (eq ?pname "Agile") (eq ?pname "Scrum"))
           then (printout t "Проект: " ?pname " -> Роль: " ?rname " (Scrum Master)" crlf)
           else (printout t "Проект: " ?pname " -> Роль: " ?rname " (Project Manager)" crlf)))

    (deffacts initial-facts
       (project-type (name "Agile") (description "Гибкий подход к управлению проектами"))
       (project-type (name "Waterfall") (description "Последовательный подход"))
       (role (name "Project Manager") (responsibility "Управление сроками и бюджетом"))
       (role (name "Scrum Master") (responsibility "Фасилитация команды, удаление препятствий"))
    )
    """

    env.build(rules)
    env.reset()
    env.run()

    return env

if __name__ == "__main__":
    expert_env = create_expert_system()
    print("\n✅ Экспертная система успешно запущена.")
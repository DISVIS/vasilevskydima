import streamlit as st
import clips

def load_expert_system():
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
    return env

st.title("🎯 Экспертная система по управлению проектами")
st.write("Выберите тип проекта, чтобы получить рекомендацию по роли.")

project_type = st.selectbox(
    "Тип проекта:",
    ["Agile", "Waterfall", "Scrum"]
)

if st.button("Получить рекомендацию"):
    env = load_expert_system()
    env.assert_string(f'(project-type (name "{project_type}"))')
    
    output = []
    def custom_print(message):
        output.append(message.strip())

    env.set_output_callback(custom_print)
    env.run()
    
    st.success("Результат:")
    for line in output:
        st.code(line)
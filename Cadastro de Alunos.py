# Cadastro de Alunos

alunos = []

while True:
    print("\n=== Cadastro de Aluno ===")

    id_aluno = input("ID: ")
    nome = input("Nome: ")
    curso = input("Curso: ")
    cidade = input("Cidade: ")
    estado = input("Estado: ")

    aluno = {
        "ID": id_aluno,
        "Nome": nome,
        "Curso": curso,
        "Cidade": cidade,
        "Estado": estado
    }

    alunos.append(aluno)

    continuar = input("\nDeseja cadastrar outro aluno? (s/n): ").lower()
    if continuar != "s":
        break

print("\n=== Lista de Alunos Cadastrados ===")
for aluno in alunos:
    print(f"""
ID: {aluno['ID']}
Nome: {aluno['Nome']}
Curso: {aluno['Curso']}
Cidade: {aluno['Cidade']}
Estado: {aluno['Estado']}
------------------------------
""")
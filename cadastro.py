import tkinter as tk
from tkinter import ttk, messagebox

# ================= JANELA =================
janela = tk.Tk()
janela.title("Sistema de Cadastro de Alunos")
janela.geometry("1000x600")
janela.configure(bg="#f5f7fa")

# ================= ESTILO =================
style = ttk.Style()
style.theme_use("clam")

style.configure(
    "Treeview",
    rowheight=28,
    font=("Segoe UI", 10)
)

style.configure(
    "Treeview.Heading",
    font=("Segoe UI", 10, "bold")
)

# ================= FUNÇÕES =================

def cadastrar():
    if not entry_id.get() or not entry_nome.get():
        messagebox.showwarning(
            "Aviso",
            "Preencha ID e Nome!"
        )
        return

    tabela.insert(
        "",
        "end",
        values=(
            entry_id.get(),
            entry_nome.get(),
            entry_curso.get(),
            entry_cidade.get(),
            entry_estado.get()
        )
    )

    limpar()

def excluir():
    selecionado = tabela.selection()

    if not selecionado:
        messagebox.showwarning(
            "Aviso",
            "Selecione um aluno!"
        )
        return

    tabela.delete(selecionado)

def limpar():
    entry_id.delete(0, tk.END)
    entry_nome.delete(0, tk.END)
    entry_curso.delete(0, tk.END)
    entry_cidade.delete(0, tk.END)
    entry_estado.delete(0, tk.END)

# ================= TOPO =================

titulo = tk.Label(
    janela,
    text="🎓 Sistema de Cadastro de Alunos",
    font=("Segoe UI", 22, "bold"),
    bg="#f5f7fa",
    fg="#1f2937"
)

titulo.pack(pady=15)

# ================= FRAME FORM =================

frame_form = tk.Frame(
    janela,
    bg="white",
    bd=1,
    relief="solid"
)

frame_form.pack(
    padx=20,
    pady=10,
    fill="x"
)

# Linha 1

tk.Label(
    frame_form,
    text="ID",
    bg="white",
    font=("Segoe UI", 10)
).grid(row=0, column=0, padx=10, pady=10)

entry_id = ttk.Entry(frame_form, width=20)
entry_id.grid(row=0, column=1)

tk.Label(
    frame_form,
    text="Nome",
    bg="white",
    font=("Segoe UI", 10)
).grid(row=0, column=2, padx=10)

entry_nome = ttk.Entry(frame_form, width=30)
entry_nome.grid(row=0, column=3)

tk.Label(
    frame_form,
    text="Curso",
    bg="white",
    font=("Segoe UI", 10)
).grid(row=1, column=0, padx=10)

entry_curso = ttk.Entry(frame_form, width=20)
entry_curso.grid(row=1, column=1)

tk.Label(
    frame_form,
    text="Cidade",
    bg="white",
    font=("Segoe UI", 10)
).grid(row=1, column=2)

entry_cidade = ttk.Entry(frame_form, width=30)
entry_cidade.grid(row=1, column=3)

tk.Label(
    frame_form,
    text="Estado",
    bg="white",
    font=("Segoe UI", 10)
).grid(row=2, column=0, padx=10, pady=10)

entry_estado = ttk.Entry(frame_form, width=20)
entry_estado.grid(row=2, column=1)

# ================= BOTÕES =================

frame_botoes = tk.Frame(
    janela,
    bg="#f5f7fa"
)

frame_botoes.pack(pady=10)

btn_cadastrar = tk.Button(
    frame_botoes,
    text="Cadastrar",
    bg="#2563eb",
    fg="white",
    font=("Segoe UI", 10, "bold"),
    width=15,
    command=cadastrar,
    cursor="hand2"
)

btn_cadastrar.grid(row=0, column=0, padx=5)

btn_excluir = tk.Button(
    frame_botoes,
    text="Excluir",
    bg="#dc2626",
    fg="white",
    font=("Segoe UI", 10, "bold"),
    width=15,
    command=excluir,
    cursor="hand2"
)

btn_excluir.grid(row=0, column=1, padx=5)

# ================= TABELA =================

frame_tabela = tk.Frame(
    janela,
    bg="white"
)

frame_tabela.pack(
    fill="both",
    expand=True,
    padx=20,
    pady=10
)

colunas = (
    "ID",
    "Nome",
    "Curso",
    "Cidade",
    "Estado"
)

tabela = ttk.Treeview(
    frame_tabela,
    columns=colunas,
    show="headings"
)

for coluna in colunas:
    tabela.heading(coluna, text=coluna)
    tabela.column(coluna, width=180)

scroll = ttk.Scrollbar(
    frame_tabela,
    orient="vertical",
    command=tabela.yview
)

tabela.configure(yscroll=scroll.set)

scroll.pack(side="right", fill="y")
tabela.pack(fill="both", expand=True)

# ================= RODAPÉ =================

rodape = tk.Label(
    janela,
    text="Sistema Acadêmico - Cadastro de Alunos",
    bg="#f5f7fa",cd
    fg="gray"
)

rodape.pack(pady=5)

janela.mainloop()
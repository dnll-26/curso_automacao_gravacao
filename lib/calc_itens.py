from    robot.api.deco  import  keyword

@keyword("Calcular Preco Total E Validar")
def calcular_preco_total_e_validar(item_total: str, tax:str) -> float:
    valor_item = float(item_total.replace("$", "").strip())
    valor_taxa = float(tax.replace("$", "").strip())

    total = round(valor_item + valor_taxa, 2)

    return  total  
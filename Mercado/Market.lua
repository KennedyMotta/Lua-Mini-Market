market = {}
cart = {}
wallet = {
    money = 2450
}

function header(title)
    print("\n+======================+")
    print("| " .. title)
    print("+======================+")
end

function menu()
    local inMarket = true
    while inMarket do
        header("MENU")
        print("[1] Adicionar produto ao mercado")
        print("[2] Remover produto do mercado")
        print("[3] Atualizar estoque")
        print("[4] Ver produtos")
        print("[5] Adicionar ao Carrinho")
        print("[6] Ver Carrinho")
        print("[7] Pagamento")
        print("[0] Sair")
        print("\nEscolha uma opcao: ")
        option = tonumber(io.read())
        if option == 1 then
            addProduct()
        elseif option == 2 then
            removeProduct()
        elseif option == 3 then
            admQtd()
        elseif option == 4 then
            marketProducts()
        elseif option == 5 then
            productToCart()
        elseif option == 6 then
            showCart()
        elseif option == 7 then
            payment()
        elseif option == 0 then
            inMarket = false
            print("\n[OK] Volte Sempre!")
        else
            print("\n[ERRO] Opcao invalida!")
        end
    end
end

function marketProducts()
    for i, product in pairs(market) do
        print(i .. " Preço: R$ " .. product.price .. " Quantidade: " .. product.qtd)
    end
end

function addProduct()
    header("ADICIONAR PRODUTO")
    io.write("Nome do produto: ")
    name = io.read()
    io.write("Preco do produto: ")
    price = tonumber(io.read())
    io.write("Quantidade do produto: ")
    qtd = tonumber(io.read())

    market[name] = {
        prodname = name,
        price = price,
        qtd = qtd
    }

    print("\n[OK] Produto '" .. name .. "' adicionado ao mercado!")
    print("\n[OK] Retornando ao menu...")
    menu()
end

function removeProduct()
    header("REMOVER PRODUTO")
    io.write("Digite o nome do produto: ")
    writedName = io.read()

    if market[writedName] then
        market[writedName] = nil
        print("\n[OK] Produto '" .. writedName .. "' removido com sucesso!")
        print("\n[OK] Retornando ao menu...")
        menu()
    else
        print("\n[ERRO] Produto não encontrado!")
        print("\n[OK] Retornando ao menu...")
        menu()
    end
end

function admQtd()
    header("ATUALIZAR ESTOQUE")
    io.write("Nome do produto: ")
    name = io.read()
    io.write("Nova quantidade: ")
    writedNumber = tonumber(io.read())

    if market[name] then
        market[name].qtd = writedNumber
        print("\n[OK] Estoque do produto '" .. name .. "' atualizado para " .. writedNumber)
        print("\n[OK] Retornando ao menu...")
        menu()
    else
        print("\n[ERRO] Produto não encontrado!")
        print("\n[OK] Retornando ao menu...")
        menu()
    end
end

function productToCart()
    header("ADICIONAR AO CARRINHO")
    io.write("Nome do produto: ")
    local writedName = io.read()
    io.write("Quantidade: ")
    local qtd = tonumber(io.read())

    if market[writedName] == nil then
        print("\n[ERRO] Produto nao existe no mercado!")
        return
    end

    if market[writedName].qtd >= qtd then
        market[writedName].qtd = market[writedName].qtd - qtd
        if cart[writedName] then
            cart[writedName].qtd = cart[writedName].qtd + qtd
        else
            cart[writedName] = {
                prodname = market[writedName].prodname,
                price = market[writedName].price,
                qtd = qtd
            }
        end

        print("\n[OK] '" .. writedName .. "' adicionado ao carrinho!")

        local wantBuy = true
        while wantBuy do
            header("DESEJA ADICIONAR MAIS PRODUTOS? (S/N)")
            wantBuy = io.read()
            wantBuy = string.lower(wantBuy)
            if wantBuy == "s" then
                productToCart()
                break
            elseif wantBuy == "n" then
                wantBuy = false
                print("\n[OK] Retornando ao menu...")
                menu()
            else
                print("\n[ERRO] Opcao invalida!")
            end
        end
    else
        print("\n[ERRO] Quantidade insuficiente no estoque!")
    end
end

function showCart()
    header("SEU CARRINHO")
    total = 0
    print("+----------------------+")
    for _, product in pairs(cart) do
        local prodTotal = product.price * product.qtd
        total = total + prodTotal
        print("| Produto: " .. product.prodname)
        print("| Preco:   " .. product.price)
        print("| Qtd:     " .. product.qtd)
        print("| SubTotal:" .. prodTotal)
        print("+----------------------+")
    end
    print("TOTAL DA COMPRA: " .. total)
    print("\n[OK] Retornando ao menu...")
    menu()
end

function payment()
    header("PAGAMENTO")
    print("Saldo atual: " .. wallet.money)
    io.write("Deseja pagar a conta? (S/N): ")
    wantPay = io.read()
    wantPay = string.lower(wantPay)
    if wantPay == "s" then
        if wallet.money >= total then
            wallet.money = wallet.money - total
            print("\n[OK] Pagamento realizado com sucesso!")
            print("Dinheiro restante: " .. wallet.money)
            cart = {}
            print("\n[OK] Retornando ao menu...")
            menu()
        else
            print("\n[ERRO] Saldo insuficiente!")
            print("\n[OK] Retornando ao menu...")
            menu()
        end
    elseif wantPay == "n" then
        print("\n[INFO] Pagamento cancelado!")
        print("\n[OK] Retornando ao menu...")
        menu()
    else
        print("\n[ERRO] Opcao invalida!")
        print("\n[OK] Retornando ao menu...")
        menu()
    end
end

menu()

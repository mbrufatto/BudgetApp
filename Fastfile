platform :ios do
    # 1. Private Lane (Não é executada diretamente)
    # Usamos underscore (_) para indicar que é uma função auxiliar
    private_lane :_build_and_upload do |options|
        # Faz o build com os parâmetros recebidos
        gym(
            scheme: options[:scheme],
            configuration: options[:configuration],
            # O output_directory é um bom parâmetro para organizar os IPA's
            output_directory: "./builds/#{options[:scheme]}"
        )

        # Faz o upload (Pilot usará o IPA que o gym acabou de criar)
        pilot(
            skip_waiting_for_build_processing: true
        )
    end

    lane :beta do
        puts "Iniciando o build para a versão Beta/TestFlight"
        _build_and_upload(
            scheme: "BudgetsApp"
            configuration: "Release"
        )
    end

    lane :release do
        puts "Iniciando o upload para a App Store"
    end

    lane :beta_app_a do |options| 
    
    # 1. Configuração Padrão
    defaults = { scheme: "App_A_Padrao_QA", configuration: "Release" }
        final_options = defaults.merge(options)

        # 2. Versionamento
        increment_build_number # Ação: Atualiza o build number no Info.plist localmente

        # 3. Compilação e Upload
        _build_and_upload(**final_options) # Chama a Private Lane (gym + pilot)

        # 4. Sincronização Git (Apenas se o upload for 100% bem-sucedido)
        commit_version_bump # Ação: Faz o commit do novo build number
        push_to_git_remote  # Ação: Envia o commit para o Azure (repo remoto)
    end 
end
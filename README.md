# NetGuard - Wi-Fi Security Scanner

🛡️ **Transforme seu smartphone em uma central de segurança Wi-Fi**

NetGuard é um aplicativo Flutter que escaneia redes Wi-Fi próximas, mede a força do sinal e identifica vulnerabilidades de segurança para manter sua conexão protegida.

## 📱 Recursos Principais

- **🔍 Escaneamento de Redes**: Detecta e exibe redes Wi-Fi próximas
- **📶 Análise de Sinal**: Mede e visualiza a força do sinal
- **🔒 Avaliação de Segurança**: Identifica vulnerabilidades básicas (WPS habilitado, criptografia fraca)
- **📋 Detalhes de Rede**: Mostra informações detalhadas sobre cada rede
- **📚 Histórico**: Armazena resultados de escaneamentos recentes localmente

## 🚀 Começando

### Pré-requisitos

- Flutter SDK (versão 3.6.0 ou superior)
- Dart SDK
- Android Studio / Xcode (para desenvolvimento em dispositivos)
- Um dispositivo físico (recomendado para teste de Wi-Fi)

### Instalação

1. **Clone o repositório**
   ```bash
   git clone https://github.com/seu-usuario/netguard.git
   cd netguard
   ```

2. **Instale as dependências**
   ```bash
   flutter pub get
   ```

3. **Execute o aplicativo**
   ```bash
   flutter run
   ```

### Configuração de Permissões

#### Android
As seguintes permissões são necessárias no `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.ACCESS_WIFI_STATE" />
<uses-permission android:name="android.permission.CHANGE_WIFI_STATE" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

#### iOS
Adicione as seguintes entradas no `ios/Runner/Info.plist`:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Este app precisa de acesso à localização para escanear redes Wi-Fi.</string>
```

## 🏗️ Arquitetura do Projeto

```
lib/
├── main.dart                 # Ponto de entrada da aplicação
├── theme.dart               # Configurações de tema
├── models/                  # Modelos de dados
│   ├── wifi_network.dart
│   └── security_assessment.dart
├── screens/                 # Telas da aplicação
│   ├── home_screen.dart
│   ├── network_detail_screen.dart
│   └── history_screen.dart
├── services/                # Serviços e lógica de negócio
│   ├── wifi_scanner_service.dart
│   └── storage_service.dart
└── widgets/                 # Componentes reutilizáveis
    ├── network_card.dart
    ├── security_badge.dart
    └── signal_strength_indicator.dart
```

## 🔧 Dependências Principais

- **[wifi_scan](https://pub.dev/packages/wifi_scan)**: Escaneamento de redes Wi-Fi
- **[permission_handler](https://pub.dev/packages/permission_handler)**: Gerenciamento de permissões
- **[shared_preferences](https://pub.dev/packages/shared_preferences)**: Armazenamento local
- **[google_fonts](https://pub.dev/packages/google_fonts)**: Fontes personalizadas

## 🛠️ Desenvolvimento

### Executar testes
```bash
flutter test
```

### Análise de código
```bash
flutter analyze
```

### Gerar build para produção

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## 📊 Funcionalidades de Segurança

O NetGuard avalia as seguintes características de segurança:

- **Tipo de Criptografia**: WEP, WPA, WPA2, WPA3
- **WPS Status**: Detecta se WPS está habilitado (vulnerabilidade)
- **Força do Sinal**: Analisa a intensidade do sinal
- **Frequência**: 2.4GHz vs 5GHz
- **Canal**: Detecta congestionamento de canal

## 🔒 Privacidade

- Todos os dados são armazenados localmente no dispositivo
- Nenhuma informação é enviada para servidores externos
- O aplicativo não coleta dados pessoais dos usuários

## 🤝 Contribuindo

1. Faça um Fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está licenciado sob a Licença MIT - veja o arquivo [LICENSE](LICENSE) para detalhes.

## ⚠️ Aviso Legal

Este aplicativo é destinado apenas para fins educacionais e de teste em suas próprias redes. Não use para atividades maliciosas ou ilegais. O usuário é responsável pelo cumprimento das leis locais.

## 📞 Suporte

Se você encontrar problemas ou tiver sugestões, abra uma [issue](https://github.com/seu-usuario/netguard/issues) no GitHub.

---

**Desenvolvido com ❤️ usando Flutter**

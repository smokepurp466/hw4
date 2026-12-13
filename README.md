дз4

Семенов Даниил Евгеньевич


Ожидаемая оценка: 6 баллов + 1 бонусный балл за Terraform 

## Выполненные шаги

1. Установил Terraform и Yandex Cloud CLI, настроил авторизацию через переменные окружения.
2. С помощью Terraform создал виртуальную сеть `hw4-network`, подсеть `hw4-subnet`, группу безопасности `hw4-test-sg` и виртуальную машину `hw4-test-vm` с Ubuntu 22.04 LTS.
3. Настроил доступ к ВМ по SSH с использованием публичного ключа и ограничил входящие SSH-подключения своим публичным IP-адресом.
4. Подключился к ВМ по SSH и выполнил команды `hostname` и `ip -brief address`.

## Параметры инфраструктуры

| Параметр | Значение |
| --- | --- |
| Зона доступности | `ru-central1-a` |
| Диапазон подсети | `10.10.0.0/24` |
| Внутренний IP ВМ | `10.10.0.24` |
| Публичный IP ВМ | `89.169.155.42` |
| Ресурсы ВМ | 2 vCPU (20% базовой производительности), 2 ГБ RAM, диск 10 ГБ |

## Подтверждение выполнения

- [Вход в консоль Yandex Cloud](screenshots/console.png)
- [Созданная сеть](screenshots/network.png)
- [Созданная подсеть](screenshots/subnet.png)
- [Виртуальная машина и её сетевые настройки](screenshots/vm.png)
- [Группа безопасности](screenshots/security.png)
- [Результат terraform apply и SSH-подключения](screenshots/ssh.png)

Terraform успешно создал четыре ресурса

Результат проверки на ВМ: команда `hostname` вывела `hw4-test-vm`, а `ip -brief address` показала сетевой интерфейс `eth0` с адресом `10.10.0.24/24`.

## Воспроизведение через Terraform

Перед запуском установите Terraform и Yandex Cloud CLI,
выполните `yc init`, создайте SSH-ключ `~/.ssh/hw4_ed25519`
и задайте переменные окружения:

```bash
export YC_TOKEN=$(yc iam create-token)
export YC_CLOUD_ID=$(yc config get cloud-id)
export YC_FOLDER_ID=$(yc config get folder-id)
export TF_VAR_admin_cidr="$(curl -4fsS https://api.ipify.org)/32"
```

При использовании другого публичного SSH-ключа нужно указать его путь в `TF_VAR_ssh_public_key_path`.

Запуск инфраструктуры:

```bash
terraform init
terraform plan
terraform apply
```

Подключение к виртуальной машине:

```bash
ssh -i ~/.ssh/hw4_ed25519 ubuntu@$(terraform output -raw test_public_ip)
```

Удаление ресурсов после завершения демонстрации:

```bash
terraform destroy
```

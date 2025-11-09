#!/bin/bash


echo "criando grupos"
groupadd GRP_VEN
groupadd GRP_ADM
groupadd GRP_SEC


echo "criando usuarios"

#setor admin
useradd carlos -p $(openssl passwd senha123) -s /bin/bash -m
gpasswd -a carlos GRP_ADM
groupdel -f carlos
passwd -e carlos

useradd maria -p $(openssl passwd senha123) -s /bin/bash -m
gpasswd -a maria GRP_ADM
groupdel -f maria
passwd -e maria

useradd joao -p $(openssl passwd senha123) -s /bin/bash -m
gpasswd -a joao GRP_ADM
groupdel -f joao
passwd -e joao

#setor vendas
useradd debora -p $(openssl passwd senha123) -s /bin/bash -m
gpasswd -a debora GRP_VEN
groupdel -f debora
passwd -e debora

useradd sebastiana -p $(openssl passwd senha123) -s /bin/bash -m
gpasswd -a sebastiana GRP_VEN
groupdel -f sebastiana
passwd -e sebastiana

useradd roberto -p $(openssl passwd senha123) -s /bin/bash -m
gpasswd -a roberto GRP_VEN
groupdel -f roberto
passwd -e roberto

#setor secretaria
useradd josefina -p $(openssl passwd senha123) -s /bin/bash -m
gpasswd -a josefina GRP_SEC
groupdel -f josefina
passwd -e josefina

useradd amanda -p $(openssl passwd senha123) -s /bin/bash -m
gpasswd -a amanda GRP_SEC
groupdel -f amanda
passwd -e amanda

useradd rogerio -p $(openssl passwd senha123) -s /bin/bash -m
gpasswd -a rogerio GRP_SEC
groupdel -f rogerio
passwd -e rogerio

#criação dos diretorios
echo "criando diretorios"
mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec


#modificando os donos dos diretorios

chown root:GRP_ADM /adm
chown root:GRP_SEC /sec
chown root:GRP_VEN /ven
chown root:root /publico

#modificando as permissoes dos diretorios

chmod 770 /adm
chmod 770 /sec
chmod 770 /ven
chmod 777 /publico

echo "Usuarios e diretorios criados com sucesso"


#!/bin/bash

#Mostrar todas reglas

sudo iptables -L -v -n --line-numbers

#Mostrar las reglas INPUT

sudo iptables -L INPUT -v -n --line-numbers

#Mostrar las reglas OUTPUT

sudo iptables -L OUTPUT -v -n --line-numbers

#Mostrar las reglas ACCEPT

sudo iptables -L -v -n | grep --color=auto ACCEPT

#Mostrar las reglas DROP

sudo iptables -L -v -n | grep --color=auto DROP





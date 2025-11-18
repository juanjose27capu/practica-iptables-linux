#!/bin/bash

#Asegurar que iptables este ejecutándose

iptables --version 

#Instalación 

sudo apt-get update
sudo apt-get install iptables

#Para que los cambios persistan: 

sudo apt-get install iptables-persistent

#Bloquear todo el trafico entrante y saliente

sudo iptables -P INPUT DROP
sudo iptables -P OUTPUT DROP

#Permitir trafico desde el host de un compañero

sudo iptables -A INPUT -s [ip-compañero]  -j ACCEPT

#Bloquear trafico desde un rango de direcciones IP

sudo iptables -A INPUT -m iprange --src-range [li]-[ls] -j DROP

#Bloquear trafico entrante y saliente hacia Google

sudo iptables -A INPUT -d www.google.com -j DROP
sudo iptables -A OUTPUT -d www.google.com -j DROP

#Bloquear el acceso al DNS

sudo iptables -A OUTPUT -p udp --dport 53 -j DROP

#Denegar el acceso a redes sociales

sudo iptables -A OUTPUT -d www.facebook.com -j DROP
sudo iptables -A OUTPUT -d www.instagram.com -j DROP
sudo iptables -A OUTPUT -d www.twitter.com -j DROP
sudo iptables -A OUTPUT -d www.x.com -j DROP
sudo iptables -A OUTPUT -d www.youtube.com -j DROP

#Denegar el acceso a los pop mail

sudo iptables -A OUTPUT -p tcp --dport 110 -j DROP

#Hacer las reglas persistentes

sudo /sbin/iptables-save
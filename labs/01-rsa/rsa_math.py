#!/usr/bin/env python3
"""Educational textbook RSA only. NEVER use in production."""
p,q,e=61,53,17
n=p*q
d=pow(e,-1,(p-1)*(q-1))
message=65
ciphertext=pow(message,e,n)
assert (n,d,ciphertext,pow(ciphertext,d,n))==(3233,2753,2790,65)
print(f"RSA toy example: public=(3233,17), private exponent={d}, ciphertext={ciphertext}")
print("PASS: toy RSA round trip")

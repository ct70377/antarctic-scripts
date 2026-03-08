# SCRIPT resets.awk
# TYPE nawk
# DATE Dec 1996
# AUTHOR Claire Swanson

BEGIN {
A = 999
}
{ if ( substr($8,3,3) != A )
     { print substr($8,3,3) }
A = substr($8,3,3) 
}

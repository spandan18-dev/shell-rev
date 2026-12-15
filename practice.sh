#!/bin/bash

# Q1 Write a shell script to display wether a user input number is even or odd.

: '
echo "Enter a number"
read num

if [ $((num % 2)) -eq 0 ]
then 
	echo "Even"
else
	echo "Odd"
 fi
'

#Q2 Write a shell script to print sum of natural numbers from 1-20.

: '
total=0
for (( i=1; i<= 20 ;i++ ))
do
	total=$((total+i))
done
echo $total
'

#Q3 Write a shell script to print multiplication table of user input number

: '
echo "Enter number"
read n

for ((i=1;i<=10;i++))
do
	echo "$n x $i = $((n * i))"
done
'

#Q4 Write a shell script to check whether a user input number is +ve or -ve.

: '
echo "enter a number"
read n

if [ $((n % 2)) -eq 0 ]
then 
	echo "Even Number"
else 
	echo "Odd Number"
fi
'

#Q5 Write a shell script to weather a given variable is empty or not.

: '
echo "Enter Some things "
read a
if [ -z $a ]
then
	echo "Empty"
else
	echo "Not Empty"
fi
'

#Q6 Write a shell script to calculate factorial of user input number.

: '
echo "Enter a number" 
read n
fac=1
for ((i=$n;i>=1;i--))
do
	fac=$((fac*i))
done
echo $fac
'

#Q7 Write a shell script to calculate count of digit in a given number.

: '
read -p "Enter a number : " n
c=0
while [ $n -gt 0 ]
do
	n=$((n/10))
	c=$((c+1))
done
echo $c
'

#Q8 Write a shell script to print product of number in a given range.

: '
read -p "Enter Starting index : " si 
read -p "Enter Ending index : " ei 
prod=1
for ((i=$si;i<=$ei;i++))
do
	prod=$((prod * i))
done
echo $prod
'

#Q9 Write a shell script to calculate sum of digit in a given number.

: '
read -p  "Enter a number : " n
sum=0
dig=0
while [ $n -gt 0 ]
do
	dig=$((n%10))
	sum=$((sum+dig))
	n=$((n/10))
done
echo $sum
'

#10 Write a shell script to print any arithmatic operation on given number based on the user input.

: '
read -p "Enter num1 : " n1
read -p "Enter num2 : " n2
read -p "Enter ops (*,+,-,/,%) : " ops
output=0
if [[ $ops == '+' ]]
then
	output=$((n1 + n2))
elif [[ $ops == '-' ]]
then
	output=$((n1 - n2))
elif [[ $ops == '*' ]]
then
	output=$((n1*n2))
elif [[ $ops == '/' ]]
then
	output=$((n1/n2))
elif [[ $ops == '%' ]]
then
	output=$((n1%n2))
else
	echo 'Invalid'
fi
echo $output
'

#Q11 Write a shell script to weather user login sucessful or not.

: '
read -p "Enter Username : " un
read -p "Enter Password : " pss

if [[ $un == 'admin' && $pss == '1234' ]]
then 
	echo "User login sucessfuly"
else
	echo "Incorrect username or password"
fi
'

#Q12 Write a shell script to print the number is divisible 3 or 5 in the user given range.

: '
read -p "Enter Starting index : " si
read -p "Enter Ending index : " ei

for (( i=$si;i<=$ei;i++ ))
do
	if (( $((i%3)) == 0 && $((i%5)) == 0 ))
	then
		echo $i
	fi
done
'

#Q13 Write a shell script to print odd number in user given range.

: '
read -p "Enter Starting index : " si
read -p "Enter Ending index : " ei

for (( i=$si;i<=$ei;i++ ))
do
        if (( $((i%2)) != 0 ))
        then
                echo $i
        fi
done
'


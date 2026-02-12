        #!/bin/bash
        score=0
        expectedOutput=$1
        studentOutput=$2


        while read studentKey ;  do
            git clone https://github.com/CSE2307SP26/$studentKey.git
            cd $studentKey
            git checkout cipher 
            git checkout `git rev-list -1 --before="2026-02-12 10:00 CST" cipher`
            javac Cipher.java
            java Cipher 
            if [[ -f "$studentOutput" ]]  
            then 
                if diff -q "$studentOutput" "../$expectedOutput" > /dev/null 
                then 
                    score=1
                    echo "$studentKey: $score"
                else   
                    score=0
                    echo "$studentKey: $score"
                fi
            else   
                    score=0
                    echo "$studentKey: $score"
            fi 
            git checkout main 
            cd .. 
        done 
{ sum+=$5
  if (NR == 1){
          min=$5
          max=$5
          min_name=$9
          max_name=$9
  }
if ($5>max)
        {
                max=$5
                max_name=$9
        }
if ($5 < min) {
        min=$5
        min_name=$9
}} END{
print "sum: " sum
print "files ", NR
if ( statse == 1 ){
        print max_name " " max
        print min_name " " min
}}

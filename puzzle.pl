%The Smith family and their three children want to pay a visit
%but they do not all have the time to do so.
%Who is coming and who is not?
%Following are few hints regarding who will go and who will not:
%If Mr Smith comes, his wife will come too.
%At least one of their two sons Matt and John will come.
%Either Mrs Smith or Tim will come, but not both.
%Either Tim and John will come, or neither will come.
%If Matt comes, then John and his father will also come.
puzzel_2(X) :- X = [Mr, Ms, Tim, Matt, John],
    %assienging them either a yes or no
    member(Mr, [yes, no]),
    member(Ms, [yes, no]),
    member(Tim, [yes, no]),
    member(Matt, [yes, no]),
    member(John, [yes, no]),
    
    %if mr is comeing, so is ms
    (Mr == yes ->  Ms == yes ; true),
    
    %at least 1 of the 2 sons (Matt and John) will come
    (Matt == yes ; John == yes),
    
    %either Ms or Tim will come, but not both (got in an argument some day)
    ((Ms == yes, Tim == no);
     (Tim == yes, Ms == no)),
    
    %both tim and john will come together
    ((Tim == yes , John == yes);
      (Tim == no , John == no)),
    
    %if matt comes, then so does the father and john
    (Matt == yes ->  (Mr == yes , John == yes) ; true).

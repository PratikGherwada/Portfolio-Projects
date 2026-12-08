/* Simulated rows with the same column name as the project's data. suicides_no arrives as text, two entries carry a stray letter. */
data suicide;
  length suicides_no $8;
  input suicides_no $ @@;
datalines;
21 16 14 1 9a 1200 600 450 2100 900 40a 300 110 80 60 25
;
run;

/* Cleaning step as written */
data suicide_as_written;
set suicide(rename=(suicides_no=tmp_id));
	DIGITS=compress(tmp_id, , 'kd');

	if findc(tmp_id, 'a', 'i') then
		suicides_no=input(DIGITS, 5.);
drop tmp_id;
run;

/* Same step with an else branch that keeps the clean values */
data suicide_with_else;
set suicide(rename=(suicides_no=tmp_id));
	DIGITS=compress(tmp_id, , 'kd');

	if findc(tmp_id, 'a', 'i') then
		suicides_no=input(DIGITS, 5.);
	else suicides_no=input(DIGITS, 5.);
drop tmp_id;
run;

title "As written";
proc means data=suicide_as_written n nmiss sum maxdec=0;
var suicides_no;
run;

title "With else branch";
proc means data=suicide_with_else n nmiss sum maxdec=0;
var suicides_no;
run;

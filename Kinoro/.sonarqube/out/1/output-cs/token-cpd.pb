˚
IC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\WeatherForecast.cs
	namespace 	
Kinoro
 
. 
Server 
{ 
public 

class 
WeatherForecast  
{ 
public 
DateOnly 
Date 
{ 
get "
;" #
set$ '
;' (
}) *
public 
int 
TemperatureC 
{  !
get" %
;% &
set' *
;* +
}, -
public		 
int		 
TemperatureF		 
=>		  "
$num		# %
+		& '
(		( )
int		) ,
)		, -
(		- .
TemperatureC		. :
/		; <
$num		= C
)		C D
;		D E
public 
string 
? 
Summary 
{  
get! $
;$ %
set& )
;) *
}+ ,
} 
} ò
PC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\StudentService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class 
StudentService 
:  !
IStudentService" 1
{ 
private		 
readonly		 
IMongoCollection		 )
<		) *
Student		* 1
>		1 2
	_students		3 <
;		< =
public 
StudentService 
( )
IStudentStoreDatabaseSettings ;
settings< D
,D E
IMongoClientF R
mongoClientS ^
)^ _
{ 	
var 
database 
= 
mongoClient &
.& '
GetDatabase' 2
(2 3
settings3 ;
.; <
DatabaseName< H
)H I
;I J
	_students 
= 
database  
.  !
GetCollection! .
<. /
Student/ 6
>6 7
(7 8
settings8 @
.@ A"
StudentsCollectionNameA W
)W X
;X Y
} 	
public 
Student 
Create 
( 
Student %
student& -
)- .
{ 	
	_students 
. 
	InsertOne 
(  
student  '
)' (
;( )
return 
student 
; 
} 	
public 
List 
< 
Student 
> 
Get  
(  !
)! "
{ 	
var 
listStudents 
= 
	_students (
.( )
Find) -
(- .
student. 5
=>6 8
true9 =
)= >
.> ?
ToList? E
(E F
)F G
;G H
return 
listStudents 
;  
} 	
public 
Student 
Get 
( 
string !
id" $
)$ %
{   	
var!! 

getStudent!! 
=!! 
	_students!! &
.!!& '
Find!!' +
<!!+ ,
Student!!, 3
>!!3 4
(!!4 5
student!!5 <
=>!!= ?
student!!@ G
.!!G H
	StudentId!!H Q
==!!R T
id!!U W
)!!W X
.!!X Y
FirstOrDefault!!Y g
(!!g h
)!!h i
;!!i j
return## 

getStudent## 
;## 
}$$ 	
public&& 
void&& 
Remove&& 
(&& 
string&& !
id&&" $
)&&$ %
{'' 	
	_students(( 
.(( 
	DeleteOne(( 
(((  
student((  '
=>((( *
student((+ 2
.((2 3
	StudentId((3 <
==((= ?
id((@ B
)((B C
;((C D
})) 	
public++ 
void++ 
Update++ 
(++ 
string++ !
id++" $
,++$ %
Student++& -
	studentIn++. 7
)++7 8
{,, 	
	_students-- 
.-- 

ReplaceOne--  
(--  !
student--! (
=>--) +
student--, 3
.--3 4
	StudentId--4 =
==--> @
id--A C
,--C D
	studentIn--E N
)--N O
;--O P
}.. 	
}// 
}00 †)
OC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\RefundService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class 
RefundService 
:  
IRefundService! /
{ 
private		 
readonly		 
IMongoCollection		 )
<		) *
Refund		* 0
>		0 1
_refunds		2 :
;		: ;
public 
RefundService 
( %
IRefundCollectionSettings 6
settings7 ?
,? @"
IMongoDatabaseSettingsA W
dbX Z
,Z [
IMongoClient\ h
mongoClienti t
)t u
{ 	
var 
database 
= 
mongoClient &
.& '
GetDatabase' 2
(2 3
db3 5
.5 6
DatabaseName6 B
)B C
;C D
_refunds 
= 
database 
.  
GetCollection  -
<- .
Refund. 4
>4 5
(5 6
settings6 >
.> ? 
RefundCollectionName? S
)S T
;T U
} 	
public 
List 
< 
Refund 
> 
GetAllRefunds )
() *
)* +
{ 	
return 
_refunds 
. 
Find  
(  !
refund! '
=>( *
true+ /
)/ 0
.0 1
ToList1 7
(7 8
)8 9
;9 :
} 	
public 
List 
< 
Refund 
>  
GetAllRefundsByOrgID 0
(0 1
string1 7
orgId8 =
)= >
{ 	
var 
filter 
= 
Builders !
<! "
Refund" (
>( )
.) *
Filter* 0
.0 1
	ElemMatch1 :
(: ;
refund 
=> 
refund  
.  !
Order! &
.& '
PackageDetails' 5
,5 6
packageDetail 
=>  
packageDetail! .
.. /
Package/ 6
.6 7
OrgId7 <
=== ?
orgId@ E
)E F
;F G
return 
_refunds 
. 
Find  
(  !
filter! '
)' (
.( )
ToList) /
(/ 0
)0 1
;1 2
} 	
public 
Refund 
	AddRefund 
(  
Refund  &
refund' -
)- .
{   	
_refunds!! 
.!! 
	InsertOne!! 
(!! 
refund!! %
)!!% &
;!!& '
return"" 
refund"" 
;"" 
}## 	
public&& 
void&& (
UpdateRefundStatusByRefundId&& 0
(&&0 1
string&&1 7
refundId&&8 @
,&&@ A
Refund&&B H
refundIn&&I Q
)&&Q R
{'' 	
var(( 
existingRefund(( 
=((  
_refunds((! )
.(() *
Find((* .
<((. /
Refund((/ 5
>((5 6
(((6 7
refund((7 =
=>((> @
refund((A G
.((G H
RefundId((H P
==((Q S
refundId((T \
)((\ ]
.((] ^
FirstOrDefault((^ l
(((l m
)((m n
;((n o
if++ 
(++ 
existingRefund++ 
.++ 
RefundStatus++ +
!=++, .
refundIn++/ 7
.++7 8
RefundStatus++8 D
)++D E
{,, 
var-- 
filter-- 
=-- 
Builders-- %
<--% &
Refund--& ,
>--, -
.--- .
Filter--. 4
.--4 5
Eq--5 7
(--7 8
refund--8 >
=>--? A
refund--B H
.--H I
RefundId--I Q
,--Q R
refundId--S [
)--[ \
;--\ ]
var.. 
update.. 
=.. 
Builders.. %
<..% &
Refund..& ,
>.., -
...- .
Update... 4
...4 5
Set..5 8
(..8 9
refund..9 ?
=>..@ B
refund..C I
...I J
RefundStatus..J V
,..V W
refundIn..X `
...` a
RefundStatus..a m
)..m n
;..n o
_refunds00 
.00 
	UpdateOne00 "
(00" #
filter00# )
,00) *
update00+ 1
)001 2
;002 3
}11 
}22 	
public44 
void44 "
DeleteRefundByRefundId44 *
(44* +
string44+ 1
refundId442 :
)44: ;
{55 	
_refunds66 
.66 
	DeleteOne66 
(66 
refund66 %
=>66& (
refund66) /
.66/ 0
RefundId660 8
==669 ;
refundId66< D
)66D E
;66E F
}77 	
}88 
}99 πW
UC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\PlantingTeamService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class 
PlantingTeamService $
:% & 
IPlantingTeamService' ;
{ 
private		 
readonly		 
IMongoCollection		 )
<		) *
PlantingTeam		* 6
>		6 7
_plantingTeams		8 F
;		F G
public 
PlantingTeamService "
(" #+
IPlantingTeamCollectionSettings# B
settingsC K
,K L"
IMongoDatabaseSettingsM c
dbd f
,f g
IMongoClienth t
mongoClient	u Ä
)
Ä Å
{ 	
var 
database 
= 
mongoClient &
.& '
GetDatabase' 2
(2 3
db3 5
.5 6
DatabaseName6 B
)B C
;C D
_plantingTeams 
= 
database %
.% &
GetCollection& 3
<3 4
PlantingTeam4 @
>@ A
(A B
settingsB J
.J K&
PlantingTeamCollectionNameK e
)e f
;f g
} 	
public 
PlantingTeam 
CreatePlantingTeam .
(. /
PlantingTeam/ ;
plantingTeam< H
)H I
{ 	
_plantingTeams 
. 
	InsertOne $
($ %
plantingTeam% 1
)1 2
;2 3
return 
plantingTeam 
;  
} 	
public 
PlantingTeam 
GetPlantingTeam +
(+ ,
string, 2
id3 5
)5 6
{ 	
var 
getPlantingTeam 
=  !
_plantingTeams" 0
.0 1
Find1 5
<5 6
PlantingTeam6 B
>B C
(C D
plantingTeamD P
=>Q S
plantingTeamT `
.` a
TeamIda g
==h j
idk m
)m n
.n o
FirstOrDefaulto }
(} ~
)~ 
;	 Ä
return 
getPlantingTeam "
;" #
} 	
public   
List   
<   
PlantingTeam    
>    !
GetAllPlantingTeams  " 5
(  5 6
)  6 7
{!! 	
var"" 
listPlantingTeams"" !
=""" #
_plantingTeams""$ 2
.""2 3
Find""3 7
(""7 8
plantingTeam""8 D
=>""E G
true""H L
)""L M
.""M N
ToList""N T
(""T U
)""U V
;""V W
return$$ 
listPlantingTeams$$ $
;$$$ %
}%% 	
public'' 
List'' 
<'' 
PlantingTeam''  
>''  !
GetPlantingTeams''" 2
(''2 3
string''3 9
orgId'': ?
)''? @
{(( 	
var)) 
listPlantingTeams)) !
=))" #
_plantingTeams))$ 2
.))2 3
Find))3 7
())7 8
plantingTeam))8 D
=>))E G
plantingTeam))H T
.))T U
OrgId))U Z
==))[ ]
orgId))^ c
)))c d
.))d e
ToList))e k
())k l
)))l m
;))m n
return++ 
listPlantingTeams++ $
;++$ %
},, 	
public.. 
void.. 
RemovePlantingTeam.. &
(..& '
string..' -
id... 0
)..0 1
{// 	
_plantingTeams00 
.00 
	DeleteOne00 $
(00$ %
plantingTeam00% 1
=>002 4
plantingTeam005 A
.00A B
TeamId00B H
==00I K
id00L N
)00N O
;00O P
}11 	
public33 
void33 
UpdatePlantingTeam33 &
(33& '
string33' -
id33. 0
,330 1
PlantingTeam332 >
plantingTeamIn33? M
)33M N
{44 	
var55  
existingPlantingTeam55 $
=55% &
_plantingTeams55' 5
.555 6
Find556 :
<55: ;
PlantingTeam55; G
>55G H
(55H I
plantingTeam55I U
=>55V X
plantingTeam55Y e
.55e f
TeamId55f l
==55m o
id55p r
)55r s
.55s t
FirstOrDefault	55t Ç
(
55Ç É
)
55É Ñ
;
55Ñ Ö
if88 
(88  
existingPlantingTeam88 $
.88$ %
TeamName88% -
!=88. 0
plantingTeamIn881 ?
.88? @
TeamName88@ H
&&88I K
plantingTeamIn88L Z
.88Z [
TeamName88[ c
!=88d f
null88g k
)88k l
{99 
var:: 
filter:: 
=:: 
Builders:: %
<::% &
PlantingTeam::& 2
>::2 3
.::3 4
Filter::4 :
.::: ;
Eq::; =
(::= >
$str::> C
,::C D
id::E G
)::G H
;::H I
var;; 
teamNameUpdate;; "
=;;# $
Builders;;% -
<;;- .
PlantingTeam;;. :
>;;: ;
.;;; <
Update;;< B
.;;B C
Set;;C F
(;;F G
$str;;G Q
,;;Q R
plantingTeamIn;;S a
.;;a b
TeamName;;b j
);;j k
;;;k l
_plantingTeams== 
.== 
	UpdateOne== (
(==( )
filter==) /
,==/ 0
teamNameUpdate==1 ?
)==? @
;==@ A
}>> 
if@@ 
(@@  
existingPlantingTeam@@ $
.@@$ %
TeamDesc@@% -
!=@@. 0
plantingTeamIn@@1 ?
.@@? @
TeamDesc@@@ H
&&@@I K
plantingTeamIn@@L Z
.@@Z [
TeamDesc@@[ c
!=@@d f
null@@g k
)@@k l
{AA 
varBB 
filterBB 
=BB 
BuildersBB %
<BB% &
PlantingTeamBB& 2
>BB2 3
.BB3 4
FilterBB4 :
.BB: ;
EqBB; =
(BB= >
$strBB> C
,BBC D
idBBE G
)BBG H
;BBH I
varCC 
teamDescUpdateCC "
=CC# $
BuildersCC% -
<CC- .
PlantingTeamCC. :
>CC: ;
.CC; <
UpdateCC< B
.CCB C
SetCCC F
(CCF G
$strCCG Q
,CCQ R
plantingTeamInCCS a
.CCa b
TeamDescCCb j
)CCj k
;CCk l
_plantingTeamsEE 
.EE 
	UpdateOneEE (
(EE( )
filterEE) /
,EE/ 0
teamDescUpdateEE1 ?
)EE? @
;EE@ A
}FF 
ifII 
(II 
plantingTeamInII 
.II 
PlantingMemberII -
.II- .
CountII. 3
>II4 5
$numII6 7
)II7 8
{JJ 
varKK 
filterKK 
=KK 
BuildersKK %
<KK% &
PlantingTeamKK& 2
>KK2 3
.KK3 4
FilterKK4 :
.KK: ;
EqKK; =
(KK= >
$strKK> C
,KKC D
idKKE G
)KKG H
;KKH I
varLL  
plantingMemberUpdateLL (
=LL) *
BuildersLL+ 3
<LL3 4
PlantingTeamLL4 @
>LL@ A
.LLA B
UpdateLLB H
.LLH I
SetLLI L
(LLL M
$strLLM ]
,LL] ^
plantingTeamInLL_ m
.LLm n
PlantingMemberLLn |
)LL| }
;LL} ~
_plantingTeamsNN 
.NN 
	UpdateOneNN (
(NN( )
filterNN) /
,NN/ 0 
plantingMemberUpdateNN1 E
)NNE F
;NNF G
}OO 
ifRR 
(RR 
plantingTeamInRR 
.RR 
PlantingMemberRR -
.RR- .
CountRR. 3
==RR4 6
$numRR7 8
)RR8 9
{SS 
varTT 
filterTT 
=TT 
BuildersTT %
<TT% &
PlantingTeamTT& 2
>TT2 3
.TT3 4
FilterTT4 :
.TT: ;
EqTT; =
(TT= >
$strTT> C
,TTC D
idTTE G
)TTG H
;TTH I
varUU  
plantingMemberUpdateUU (
=UU) *
BuildersUU+ 3
<UU3 4
PlantingTeamUU4 @
>UU@ A
.UUA B
UpdateUUB H
.UUH I
SetUUI L
(UUL M
$strUUM ]
,UU] ^
plantingTeamInUU_ m
.UUm n
PlantingMemberUUn |
)UU| }
;UU} ~
_plantingTeamsWW 
.WW 
	UpdateOneWW (
(WW( )
filterWW) /
,WW/ 0 
plantingMemberUpdateWW1 E
)WWE F
;WWF G
}XX 
}YY 	
public[[ 
void[[ 6
*UpdateIsLeaderPlantingMemberInPlantingTeam[[ >
([[> ?
string[[? E
teamId[[F L
,[[L M
string[[N T
memberId[[U ]
,[[] ^
bool[[_ c
isLeader[[d l
)[[l m
{\\ 	
var^^  
existingPlantingTeam^^ $
=^^% &
_plantingTeams^^' 5
.^^5 6
Find^^6 :
<^^: ;
PlantingTeam^^; G
>^^G H
(^^H I
plantingTeam^^I U
=>^^V X
plantingTeam^^Y e
.^^e f
TeamId^^f l
==^^m o
teamId^^p v
)^^v w
.^^w x
FirstOrDefault	^^x Ü
(
^^Ü á
)
^^á à
;
^^à â
varaa 
plantingMemberaa 
=aa   
existingPlantingTeamaa! 5
.aa5 6
PlantingMemberaa6 D
.aaD E
FindaaE I
(aaI J
memberaaJ P
=>aaQ S
memberaaT Z
.aaZ [
MemberIdaa[ c
==aad f
memberIdaag o
)aao p
;aap q
plantingMemberdd 
!dd 
.dd 
isLeaderdd $
=dd% &
isLeaderdd' /
;dd/ 0
vargg 
filtergg 
=gg 
Buildersgg !
<gg! "
PlantingTeamgg" .
>gg. /
.gg/ 0
Filtergg0 6
.gg6 7
Eqgg7 9
(gg9 :
$strgg: ?
,gg? @
teamIdggA G
)ggG H
;ggH I
varhh  
plantingMemberUpdatehh $
=hh% &
Buildershh' /
<hh/ 0
PlantingTeamhh0 <
>hh< =
.hh= >
Updatehh> D
.hhD E
SethhE H
(hhH I
$strhhI Y
,hhY Z 
existingPlantingTeamhh[ o
.hho p
PlantingMemberhhp ~
)hh~ 
;	hh Ä
_plantingTeamsjj 
.jj 
	UpdateOnejj $
(jj$ %
filterjj% +
,jj+ , 
plantingMemberUpdatejj- A
)jjA B
;jjB C
}kk 	
}mm 
}nn ßZ
WC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\PlantingMemberService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class !
PlantingMemberService &
:' ("
IPlantingMemberService) ?
{ 
private		 
readonly		 
IMongoCollection		 )
<		) *
PlantingMember		* 8
>		8 9
_plantingMembers		: J
;		J K
public !
PlantingMemberService $
($ %-
!IPlantingMemberCollectionSettings% F
settingsG O
,O P"
IMongoDatabaseSettingsQ g
dbh j
,j k
IMongoClientl x
mongoClient	y Ñ
)
Ñ Ö
{ 	
var 
database 
= 
mongoClient &
.& '
GetDatabase' 2
(2 3
db3 5
.5 6
DatabaseName6 B
)B C
;C D
_plantingMembers 
= 
database '
.' (
GetCollection( 5
<5 6
PlantingMember6 D
>D E
(E F
settingsF N
.N O(
PlantingMemberCollectionNameO k
)k l
;l m
} 	
public 
PlantingMember  
CreatePlantingMember 2
(2 3
PlantingMember3 A
plantingMemberB P
)P Q
{ 	
_plantingMembers 
. 
	InsertOne &
(& '
plantingMember' 5
)5 6
;6 7
return 
plantingMember !
;! "
} 	
public 
List 
< 
PlantingMember "
>" #
GetPlantingMembers$ 6
(6 7
)7 8
{ 	
var 
listPlantingMembers #
=$ %
_plantingMembers& 6
.6 7
Find7 ;
(; <
plantingMember< J
=>K M
trueN R
)R S
.S T
ToListT Z
(Z [
)[ \
;\ ]
return 
listPlantingMembers &
;& '
} 	
public 
PlantingMember 
GetPlantingMember /
(/ 0
string0 6
id7 9
)9 :
{ 	
var   
getPlantingMember   !
=  " #
_plantingMembers  $ 4
.  4 5
Find  5 9
<  9 :
PlantingMember  : H
>  H I
(  I J
plantingMember  J X
=>  Y [
plantingMember  \ j
.  j k
MemberId  k s
==  t v
id  w y
)  y z
.  z {
FirstOrDefault	  { â
(
  â ä
)
  ä ã
;
  ã å
return"" 
getPlantingMember"" $
;""$ %
}## 	
public%% 
PlantingMember%% %
GetPlantingMemberByUserId%% 7
(%%7 8
string%%8 >
userId%%? E
)%%E F
{%%F G
var&& 
getPlantingMember&& !
=&&" #
_plantingMembers&&$ 4
.&&4 5
Find&&5 9
<&&9 :
PlantingMember&&: H
>&&H I
(&&I J
plantingMember&&J X
=>&&Y [
plantingMember&&\ j
.&&j k
User&&k o
.&&o p
UserId&&p v
==&&w y
userId	&&z Ä
)
&&Ä Å
.
&&Å Ç
FirstOrDefault
&&Ç ê
(
&&ê ë
)
&&ë í
;
&&í ì
return(( 
getPlantingMember(( $
;(($ %
})) 	
public++ 
void++  
RemovePlantingMember++ (
(++( )
string++) /
id++0 2
)++2 3
{,, 	
_plantingMembers.. 
... 
	DeleteOne.. &
(..& '
plantingMember..' 5
=>..6 8
plantingMember..9 G
...G H
MemberId..H P
==..Q S
id..T V
)..V W
;..W X
}// 	
public11 
void11  
UpdatePlantingMember11 (
(11( )
string11) /
id110 2
,112 3
PlantingMember114 B
plantingMemberIn11C S
)11S T
{22 	
var77 "
existingPlantingMember77 &
=77' (
_plantingMembers77) 9
.779 :
Find77: >
<77> ?
PlantingMember77? M
>77M N
(77N O
plantingMember77O ]
=>77^ `
plantingMember77a o
.77o p
MemberId77p x
==77y {
id77| ~
)77~ 
.	77 Ä
FirstOrDefault
77Ä é
(
77é è
)
77è ê
;
77ê ë
if:: 
(:: "
existingPlantingMember:: &
.::& '
TeamId::' -
!=::. 0
plantingMemberIn::1 A
.::A B
TeamId::B H
)::H I
{;; 
var<< 
filter<< 
=<< 
Builders<< %
<<<% &
PlantingMember<<& 4
><<4 5
.<<5 6
Filter<<6 <
.<<< =
Eq<<= ?
(<<? @
$str<<@ E
,<<E F
id<<G I
)<<I J
;<<J K
var== 
teamIdUpdate==  
===! "
Builders==# +
<==+ ,
PlantingMember==, :
>==: ;
.==; <
Update==< B
.==B C
Set==C F
(==F G
$str==G O
,==O P
plantingMemberIn==Q a
.==a b
TeamId==b h
)==h i
;==i j
_plantingMembers??  
.??  !
	UpdateOne??! *
(??* +
filter??+ 1
,??1 2
teamIdUpdate??3 ?
)??? @
;??@ A
}@@ 
ifCC 
(CC "
existingPlantingMemberCC &
.CC& '
StatusCC' -
!=CC. 0
plantingMemberInCC1 A
.CCA B
StatusCCB H
)CCH I
{DD 
varEE 
filterEE 
=EE 
BuildersEE %
<EE% &
PlantingMemberEE& 4
>EE4 5
.EE5 6
FilterEE6 <
.EE< =
EqEE= ?
(EE? @
$strEE@ E
,EEE F
idEEG I
)EEI J
;EEJ K
varFF 
statusUpdateFF  
=FF! "
BuildersFF# +
<FF+ ,
PlantingMemberFF, :
>FF: ;
.FF; <
UpdateFF< B
.FFB C
SetFFC F
(FFF G
$strFFG O
,FFO P
plantingMemberInFFQ a
.FFa b
StatusFFb h
)FFh i
;FFi j
_plantingMembersHH  
.HH  !
	UpdateOneHH! *
(HH* +
filterHH+ 1
,HH1 2
statusUpdateHH3 ?
)HH? @
;HH@ A
}II 
ifKK 
(KK "
existingPlantingMemberKK &
.KK& '
UserKK' +
!=KK, .
plantingMemberInKK/ ?
.KK? @
UserKK@ D
)KKD E
{KKE F
varMM 
filterMM 
=MM 
BuildersMM %
<MM% &
PlantingMemberMM& 4
>MM4 5
.MM5 6
FilterMM6 <
.MM< =
EqMM= ?
(MM? @
$strMM@ E
,MME F
idMMG I
)MMI J
;MMJ K
varNN 

userUpdateNN 
=NN  
BuildersNN! )
<NN) *
PlantingMemberNN* 8
>NN8 9
.NN9 :
UpdateNN: @
.NN@ A
SetNNA D
(NND E
$strNNE K
,NNK L
plantingMemberInNNM ]
.NN] ^
UserNN^ b
)NNb c
;NNc d
_plantingMembersPP  
.PP  !
	UpdateOnePP! *
(PP* +
filterPP+ 1
,PP1 2

userUpdatePP3 =
)PP= >
;PP> ?
}QQ 
}XX 	
publicZZ 
voidZZ  
UpdateLeaderOrMemberZZ (
(ZZ( )
stringZZ) /
memberIdZZ0 8
,ZZ8 9
PlantingMemberZZ: H
plantingMemberInZZI Y
)ZZY Z
{ZZ[ \
var[[ "
existingPlantingMember[[ &
=[[' (
_plantingMembers[[) 9
.[[9 :
Find[[: >
<[[> ?
PlantingMember[[? M
>[[M N
([[N O
plantingMember[[O ]
=>[[^ `
plantingMember[[a o
.[[o p
MemberId[[p x
==[[y {
memberId	[[| Ñ
)
[[Ñ Ö
.
[[Ö Ü
FirstOrDefault
[[Ü î
(
[[î ï
)
[[ï ñ
;
[[ñ ó
if^^ 
(^^ "
existingPlantingMember^^ &
.^^& '
isLeader^^' /
!=^^0 2
plantingMemberIn^^3 C
.^^C D
isLeader^^D L
)^^L M
{__ 
var`` 
filter`` 
=`` 
Builders`` %
<``% &
PlantingMember``& 4
>``4 5
.``5 6
Filter``6 <
.``< =
Eq``= ?
(``? @
$str``@ E
,``E F
memberId``G O
)``O P
;``P Q
varaa 
isLeaderUpdateaa "
=aa# $
Buildersaa% -
<aa- .
PlantingMemberaa. <
>aa< =
.aa= >
Updateaa> D
.aaD E
SetaaE H
(aaH I
$straaI S
,aaS T
plantingMemberInaaU e
.aae f
isLeaderaaf n
)aan o
;aao p
_plantingMemberscc  
.cc  !
	UpdateOnecc! *
(cc* +
filtercc+ 1
,cc1 2
isLeaderUpdatecc3 A
)ccA B
;ccB C
}dd 
}ee 	
publicgg 
voidgg &
UpdateTeamIdPlantingMembergg .
(gg. /
stringgg/ 5
memberIdgg6 >
,gg> ?
PlantingMembergg@ N
plantingMemberInggO _
)gg_ `
{hh 	
varii "
existingPlantingMemberii &
=ii' (
_plantingMembersii) 9
.ii9 :
Findii: >
<ii> ?
PlantingMemberii? M
>iiM N
(iiN O
plantingMemberiiO ]
=>ii^ `
plantingMemberiia o
.iio p
MemberIdiip x
==iiy {
memberId	ii| Ñ
)
iiÑ Ö
.
iiÖ Ü
FirstOrDefault
iiÜ î
(
iiî ï
)
iiï ñ
;
iiñ ó
ifll 
(ll "
existingPlantingMemberll &
.ll& '
TeamIdll' -
!=ll. 0
plantingMemberInll1 A
.llA B
TeamIdllB H
)llH I
{mm 
varnn 
filternn 
=nn 
Buildersnn %
<nn% &
PlantingMembernn& 4
>nn4 5
.nn5 6
Filternn6 <
.nn< =
Eqnn= ?
(nn? @
$strnn@ E
,nnE F
memberIdnnG O
)nnO P
;nnP Q
varoo 
teamIdUpdateoo  
=oo! "
Buildersoo# +
<oo+ ,
PlantingMemberoo, :
>oo: ;
.oo; <
Updateoo< B
.ooB C
SetooC F
(ooF G
$strooG O
,ooO P
plantingMemberInooQ a
.ooa b
TeamIdoob h
)ooh i
;ooi j
_plantingMembersqq  
.qq  !
	UpdateOneqq! *
(qq* +
filterqq+ 1
,qq1 2
teamIdUpdateqq3 ?
)qq? @
;qq@ A
}rr 
}ss 	
}tt 
}uu ≠M
PC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\PackageService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class 
PackageService 
:  !
IPackageService" 1
{		 
private

 
readonly

 
IMongoCollection

 )
<

) *
Package

* 1
>

1 2
	_packages

3 <
;

< =
public 
PackageService 
( &
IPackageCollectionSettings 8
settings9 A
,A B"
IMongoDatabaseSettingsC Y
dbZ \
,\ ]
IMongoClient^ j
mongoClientk v
)v w
{ 	
var 
database 
= 
mongoClient &
.& '
GetDatabase' 2
(2 3
db3 5
.5 6
DatabaseName6 B
)B C
;C D
	_packages 
= 
database  
.  !
GetCollection! .
<. /
Package/ 6
>6 7
(7 8
settings8 @
.@ A!
PackageCollectionNameA V
)V W
;W X
} 	
public 
Package 

AddPackage !
(! "
Package" )
package* 1
)1 2
{ 	
	_packages 
. 
	InsertOne 
(  
package  '
)' (
;( )
return 
package 
; 
} 	
public 
List 
< 
Package 
> 
GetAllPackages +
(+ ,
), -
{ 	
var 
listPackages 
= 
	_packages (
.( )
Find) -
(- .
package. 5
=>6 8
true9 =
)= >
.> ?
ToList? E
(E F
)F G
;G H
return 
listPackages 
;  
} 	
public   
List   
<   
Package   
>    
GetAllPackageByOrgID   1
(  1 2
string  2 8
orgId  9 >
)  > ?
{!! 	
var"" 
listPackages"" 
="" 
	_packages"" (
.""( )
Find"") -
(""- .
package"". 5
=>""6 8
package""9 @
.""@ A
OrgId""A F
==""G I
orgId""J O
)""O P
.""P Q
ToList""Q W
(""W X
)""X Y
;""Y Z
return$$ 
listPackages$$ 
;$$  
}%% 	
public'' 
Package'' 
GetPackageByPackId'' )
('') *
string''* 0
packId''1 7
)''7 8
{(( 	
var)) 

getPackage)) 
=)) 
	_packages)) &
.))& '
Find))' +
<))+ ,
Package)), 3
>))3 4
())4 5
package))5 <
=>))= ?
package))@ G
.))G H
PackId))H N
==))O Q
packId))R X
)))X Y
.))Y Z
FirstOrDefault))Z h
())h i
)))i j
;))j k
return++ 

getPackage++ 
;++ 
},, 	
public.. 
void.. !
DeletePackageByPackId.. )
(..) *
string..* 0
packId..1 7
)..7 8
{// 	
	_packages00 
.00 
	DeleteOne00 
(00  
package00  '
=>00( *
package00+ 2
.002 3
PackId003 9
==00: <
packId00= C
)00C D
;00D E
}11 	
public33 
void33  
DeletePackageByOrgId33 (
(33( )
string33) /
orgId330 5
)335 6
{336 7
	_packages44 
.44 

DeleteMany44  
(44  !
package44! (
=>44) +
package44, 3
.443 4
OrgId444 9
==44: <
orgId44= B
)44B C
;44C D
}55 	
public77 
void77 !
UpdatePackageByPackId77 )
(77) *
string77* 0
packId771 7
,777 8
Package779 @
	packageIn77A J
)77J K
{88 	
var99 
existingPackage99 
=99  !
	_packages99" +
.99+ ,
Find99, 0
<990 1
Package991 8
>998 9
(999 :
package99: A
=>99B D
package99E L
.99L M
PackId99M S
==99T V
packId99W ]
)99] ^
.99^ _
FirstOrDefault99_ m
(99m n
)99n o
;99o p
if;; 
(;; 
existingPackage;; 
==;;  "
null;;# '
);;' (
{<< 
	_packages== 
.== 

ReplaceOne== $
(==$ %
package==% ,
=>==- /
package==0 7
.==7 8
PackId==8 >
====? A
packId==B H
,==H I
	packageIn==J S
)==S T
;==T U
}>> 
ifAA 
(AA 
existingPackageAA 
?AA  
.AA  !
PackNameAA! )
!=AA* ,
	packageInAA- 6
.AA6 7
PackNameAA7 ?
&&AA@ B
	packageInAAC L
.AAL M
PackNameAAM U
!=AAV X
nullAAY ]
)AA] ^
{BB 
varCC 
filterCC 
=CC 
BuildersCC %
<CC% &
PackageCC& -
>CC- .
.CC. /
FilterCC/ 5
.CC5 6
EqCC6 8
(CC8 9
$strCC9 >
,CC> ?
packIdCC@ F
)CCF G
;CCG H
varDD 
packNameUpdateDD "
=DD# $
BuildersDD% -
<DD- .
PackageDD. 5
>DD5 6
.DD6 7
UpdateDD7 =
.DD= >
SetDD> A
(DDA B
$strDDB L
,DDL M
	packageInDDN W
.DDW X
PackNameDDX `
)DD` a
;DDa b
	_packagesFF 
.FF 
	UpdateOneFF #
(FF# $
filterFF$ *
,FF* +
packNameUpdateFF, :
)FF: ;
;FF; <
}GG 
ifII 
(II 
existingPackageII 
?II  
.II  !
PackDescII! )
!=II* ,
	packageInII- 6
.II6 7
PackDescII7 ?
&&II@ B
	packageInIIC L
.IIL M
PackDescIIM U
!=IIV X
nullIIY ]
)II] ^
{JJ 
varKK 
filterKK 
=KK 
BuildersKK %
<KK% &
PackageKK& -
>KK- .
.KK. /
FilterKK/ 5
.KK5 6
EqKK6 8
(KK8 9
$strKK9 >
,KK> ?
packIdKK@ F
)KKF G
;KKG H
varLL 
packDescUpdateLL "
=LL# $
BuildersLL% -
<LL- .
PackageLL. 5
>LL5 6
.LL6 7
UpdateLL7 =
.LL= >
SetLL> A
(LLA B
$strLLB L
,LLL M
	packageInLLN W
.LLW X
PackDescLLX `
)LL` a
;LLa b
	_packagesNN 
.NN 
	UpdateOneNN #
(NN# $
filterNN$ *
,NN* +
packDescUpdateNN, :
)NN: ;
;NN; <
}OO 
ifQQ 
(QQ 
existingPackageQQ 
?QQ  
.QQ  !
	PackPriceQQ! *
!=QQ+ -
	packageInQQ. 7
.QQ7 8
	PackPriceQQ8 A
&&QQB D
	packageInQQE N
.QQN O
	PackPriceQQO X
!=QQY [
$numQQ\ ]
)QQ] ^
{RR 
varSS 
filterSS 
=SS 
BuildersSS %
<SS% &
PackageSS& -
>SS- .
.SS. /
FilterSS/ 5
.SS5 6
EqSS6 8
(SS8 9
$strSS9 >
,SS> ?
packIdSS@ F
)SSF G
;SSG H
varTT 
packPriceUpdateTT #
=TT$ %
BuildersTT& .
<TT. /
PackageTT/ 6
>TT6 7
.TT7 8
UpdateTT8 >
.TT> ?
SetTT? B
(TTB C
$strTTC N
,TTN O
	packageInTTP Y
.TTY Z
	PackPriceTTZ c
)TTc d
;TTd e
	_packagesVV 
.VV 
	UpdateOneVV #
(VV# $
filterVV$ *
,VV* +
packPriceUpdateVV, ;
)VV; <
;VV< =
}WW 
ifYY 
(YY 
existingPackageYY 
?YY  
.YY  !
	NumOfTreeYY! *
!=YY+ -
	packageInYY. 7
.YY7 8
	NumOfTreeYY8 A
&&YYB D
	packageInYYE N
.YYN O
	NumOfTreeYYO X
!=YYY [
$numYY\ ]
)YY] ^
{ZZ 
var[[ 
filter[[ 
=[[ 
Builders[[ %
<[[% &
Package[[& -
>[[- .
.[[. /
Filter[[/ 5
.[[5 6
Eq[[6 8
([[8 9
$str[[9 >
,[[> ?
packId[[@ F
)[[F G
;[[G H
var\\ 
numOfTreeUpdate\\ #
=\\$ %
Builders\\& .
<\\. /
Package\\/ 6
>\\6 7
.\\7 8
Update\\8 >
.\\> ?
Set\\? B
(\\B C
$str\\C N
,\\N O
	packageIn\\P Y
.\\Y Z
	NumOfTree\\Z c
)\\c d
;\\d e
	_packages^^ 
.^^ 
	UpdateOne^^ #
(^^# $
filter^^$ *
,^^* +
numOfTreeUpdate^^, ;
)^^; <
;^^< =
}__ 
}`` 	
}aa 
}bb œ≤
UC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\OrganizationService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class 
OrganizationService $
:% & 
IOrganizationService' ;
{ 
private		 
readonly		 
IMongoCollection		 )
<		) *
Organization		* 6
>		6 7
_organizations		8 F
;		F G
public 
OrganizationService "
(" #+
IOrganizationCollectionSettings# B
settingsC K
,K L"
IMongoDatabaseSettingsL b
dbc e
,e f
IMongoClientg s
mongoClientt 
)	 Ä
{ 	
var 
database 
= 
mongoClient &
.& '
GetDatabase' 2
(2 3
db3 5
.5 6
DatabaseName6 B
)B C
;C D
_organizations 
= 
database %
.% &
GetCollection& 3
<3 4
Organization4 @
>@ A
(A B
settingsB J
.J K&
OrganizationCollectionNameK e
)e f
;f g
} 	
public 
Organization 
CreateOrganization .
(. /
Organization/ ;
organization< H
)H I
{ 	
_organizations 
. 
	InsertOne $
($ %
organization% 1
)1 2
;2 3
return 
organization 
;  
} 	
public 
List 
< 
Organization 
>  
GetOrganizations! 1
(1 2
)2 3
{ 	
var 
listOrganizations !
=" #
_organizations$ 2
.2 3
Find3 7
(7 8
organization8 D
=>E G
trueH L
)L M
.M N
ToListN T
(T U
)U V
;V W
return 
listOrganizations $
;$ %
} 	
public 
Organization 
GetOrganization +
(+ ,
string, 2
id3 5
)5 6
{ 	
var 
getOrganization 
=  !
_organizations" 0
.0 1
Find1 5
<5 6
Organization6 B
>B C
(C D
organizationD P
=>Q S
organizationT `
.` a
OrgIda f
==g i
idj l
)l m
.m n
FirstOrDefaultn |
(| }
)} ~
;~ 
return   
getOrganization   "
;  " #
}!! 	
public$$ 
Organization$$ #
GetOrganizationByUserId$$ 3
($$3 4
string$$4 :
id$$; =
)$$= >
{%% 	
var&& 
getOrganization&& 
=&&  !
_organizations&&" 0
.&&0 1
Find&&1 5
<&&5 6
Organization&&6 B
>&&B C
(&&C D
organization&&D P
=>&&Q S
organization&&T `
.&&` a
User&&a e
.&&e f
UserId&&f l
==&&m o
id&&p r
)&&r s
.&&s t
FirstOrDefault	&&t Ç
(
&&Ç É
)
&&É Ñ
;
&&Ñ Ö
return(( 
getOrganization(( "
;((" #
})) 	
public++ 
void++ 
RemoveOrganization++ &
(++& '
string++' -
id++. 0
)++0 1
{,, 	
_organizations-- 
.-- 
	DeleteOne-- $
(--$ %
organization--% 1
=>--2 4
organization--5 A
.--A B
OrgId--B G
==--H J
id--K M
)--M N
;--N O
}.. 	
public00 
Organization00 
CreateReferralCode00 .
(00. /
string00/ 5
id006 8
,008 9
Organization00: F
organizationIn00G U
)00U V
{11 	
var22  
existingOrganization22 $
=22% &
_organizations22' 5
.225 6
Find226 :
<22: ;
Organization22; G
>22G H
(22H I
organization22I U
=>22V X
organization22Y e
.22e f
OrgId22f k
==22l n
id22o q
)22q r
.22r s
FirstOrDefault	22s Å
(
22Å Ç
)
22Ç É
;
22É Ñ
if44 
(44  
existingOrganization44 $
==44% '
null44( ,
)44, -
{55 
_organizations66 
.66 
	InsertOne66 (
(66( )
organizationIn66) 7
)667 8
;668 9
}77 
if:: 
(:: 
(::  
existingOrganization:: %
!::% &
.::& '
OrgReferral::' 2
!=::3 5
organizationIn::6 D
.::D E
OrgReferral::E P
)::P Q
&&::R T
organizationIn::U c
.::c d
OrgReferral::d o
!=::p r
null::s w
)::w x
{;; 
var<< 
filter<< 
=<< 
Builders<< %
<<<% &
Organization<<& 2
><<2 3
.<<3 4
Filter<<4 :
.<<: ;
Eq<<; =
(<<= >
$str<<> C
,<<C D
id<<E G
)<<G H
;<<H I
var== 
update== 
=== 
Builders== %
<==% &
Organization==& 2
>==2 3
.==3 4
Update==4 :
.==: ;
Set==; >
(==> ?
$str==? L
,==L M
organizationIn==N \
.==\ ]
OrgReferral==] h
)==h i
;==i j
_organizations?? 
.?? 
	UpdateOne?? (
(??( )
filter??) /
,??/ 0
update??1 7
)??7 8
;??8 9
}@@ 
returnBB 
organizationInBB !
;BB! "
}CC 	
publicEE 
OrganizationEE 
UpdateOrganizationEE .
(EE. /
stringEE/ 5
idEE6 8
,EE8 9
OrganizationEE: F
organizationInEEG U
)EEU V
{FF 	
varGG  
existingOrganizationGG $
=GG% &
_organizationsGG' 5
.GG5 6
FindGG6 :
<GG: ;
OrganizationGG; G
>GGG H
(GGH I
organizationGGI U
=>GGV X
organizationGGY e
.GGe f
OrgIdGGf k
==GGl n
idGGo q
)GGq r
.GGr s
FirstOrDefault	GGs Å
(
GGÅ Ç
)
GGÇ É
;
GGÉ Ñ
ifII 
(II  
existingOrganizationII $
==II% '
nullII( ,
)II, -
{JJ 
_organizationsKK 
.KK 
	InsertOneKK (
(KK( )
organizationInKK) 7
)KK7 8
;KK8 9
}LL 
ifOO 
(OO 
(OO  
existingOrganizationOO %
!OO% &
.OO& '
OrgNameOO' .
!=OO/ 1
organizationInOO2 @
.OO@ A
OrgNameOOA H
)OOH I
&&OOJ L
!OOM N
stringOON T
.OOT U
IsNullOrEmptyOOU b
(OOb c
organizationInOOc q
.OOq r
OrgNameOOr y
)OOy z
)OOz {
{PP 
varQQ 
filterQQ 
=QQ 
BuildersQQ %
<QQ% &
OrganizationQQ& 2
>QQ2 3
.QQ3 4
FilterQQ4 :
.QQ: ;
EqQQ; =
(QQ= >
$strQQ> C
,QQC D
idQQE G
)QQG H
;QQH I
varRR 
updateRR 
=RR 
BuildersRR %
<RR% &
OrganizationRR& 2
>RR2 3
.RR3 4
UpdateRR4 :
.RR: ;
SetRR; >
(RR> ?
$strRR? H
,RRH I
organizationInRRJ X
.RRX Y
OrgNameRRY `
)RR` a
;RRa b
_organizationsTT 
.TT 
	UpdateOneTT (
(TT( )
filterTT) /
,TT/ 0
updateTT1 7
)TT7 8
;TT8 9
}UU 
ifXX 
(XX  
existingOrganizationXX $
!XX$ %
.XX% &
OrgDescXX& -
!=XX. 0
organizationInXX1 ?
.XX? @
OrgDescXX@ G
)XXG H
{YY 
varZZ 
filterZZ 
=ZZ 
BuildersZZ %
<ZZ% &
OrganizationZZ& 2
>ZZ2 3
.ZZ3 4
FilterZZ4 :
.ZZ: ;
EqZZ; =
(ZZ= >
$strZZ> C
,ZZC D
idZZE G
)ZZG H
;ZZH I
var[[ 
update[[ 
=[[ 
Builders[[ %
<[[% &
Organization[[& 2
>[[2 3
.[[3 4
Update[[4 :
.[[: ;
Set[[; >
([[> ?
$str[[? H
,[[H I
organizationIn[[J X
.[[X Y
OrgDesc[[Y `
)[[` a
;[[a b
_organizations]] 
.]] 
	UpdateOne]] (
(]]( )
filter]]) /
,]]/ 0
update]]1 7
)]]7 8
;]]8 9
}^^ 
ifaa 
(aa 
(aa  
existingOrganizationaa %
!aa% &
.aa& '

OrgContactaa' 1
!=aa2 4
organizationInaa5 C
.aaC D

OrgContactaaD N
)aaN O
&&aaP R
!aaS T
stringaaT Z
.aaZ [
IsNullOrEmptyaa[ h
(aah i
organizationInaai w
.aaw x

OrgContact	aax Ç
)
aaÇ É
)
aaÉ Ñ
{bb 
varcc 
filtercc 
=cc 
Builderscc %
<cc% &
Organizationcc& 2
>cc2 3
.cc3 4
Filtercc4 :
.cc: ;
Eqcc; =
(cc= >
$strcc> C
,ccC D
idccE G
)ccG H
;ccH I
vardd 
updatedd 
=dd 
Buildersdd %
<dd% &
Organizationdd& 2
>dd2 3
.dd3 4
Updatedd4 :
.dd: ;
Setdd; >
(dd> ?
$strdd? K
,ddK L
organizationInddM [
.dd[ \

OrgContactdd\ f
)ddf g
;ddg h
_organizationsff 
.ff 
	UpdateOneff (
(ff( )
filterff) /
,ff/ 0
updateff1 7
)ff7 8
;ff8 9
}gg 
ifjj 
(jj 
(jj  
existingOrganizationjj %
!jj% &
.jj& '
OrgEmailjj' /
!=jj0 2
organizationInjj3 A
.jjA B
OrgEmailjjB J
)jjJ K
&&jjL N
!jjO P
stringjjP V
.jjV W
IsNullOrEmptyjjW d
(jjd e
organizationInjje s
.jjs t
OrgEmailjjt |
)jj| }
)jj} ~
{kk 
varll 
filterll 
=ll 
Buildersll %
<ll% &
Organizationll& 2
>ll2 3
.ll3 4
Filterll4 :
.ll: ;
Eqll; =
(ll= >
$strll> C
,llC D
idllE G
)llG H
;llH I
varmm 
updatemm 
=mm 
Buildersmm %
<mm% &
Organizationmm& 2
>mm2 3
.mm3 4
Updatemm4 :
.mm: ;
Setmm; >
(mm> ?
$strmm? I
,mmI J
organizationInmmK Y
.mmY Z
OrgEmailmmZ b
)mmb c
;mmc d
_organizationsoo 
.oo 
	UpdateOneoo (
(oo( )
filteroo) /
,oo/ 0
updateoo1 7
)oo7 8
;oo8 9
}pp 
ifss 
(ss  
existingOrganizationss $
!ss$ %
.ss% &
OrgDateUpdatedss& 4
!=ss5 7
organizationInss8 F
.ssF G
OrgDateUpdatedssG U
)ssU V
{tt 
varuu 
filteruu 
=uu 
Buildersuu %
<uu% &
Organizationuu& 2
>uu2 3
.uu3 4
Filteruu4 :
.uu: ;
Equu; =
(uu= >
$struu> C
,uuC D
iduuE G
)uuG H
;uuH I
varvv 
updatevv 
=vv 
Buildersvv %
<vv% &
Organizationvv& 2
>vv2 3
.vv3 4
Updatevv4 :
.vv: ;
Setvv; >
(vv> ?
$strvv? O
,vvO P
organizationInvvQ _
.vv_ `
OrgDateUpdatedvv` n
)vvn o
;vvo p
_organizationsxx 
.xx 
	UpdateOnexx (
(xx( )
filterxx) /
,xx/ 0
updatexx1 7
)xx7 8
;xx8 9
}yy 
if{{ 
({{ 
organizationIn{{ 
.{{ 
User{{ #
!={{$ &
null{{' +
){{+ ,
{{{, -
if}} 
(}} 
(}}  
existingOrganization}} )
!}}) *
.}}* +
User}}+ /
.}}/ 0
Fullname}}0 8
!=}}9 ;
organizationIn}}< J
.}}J K
User}}K O
.}}O P
Fullname}}P X
)}}X Y
&&}}Z \
!}}] ^
string}}^ d
.}}d e
IsNullOrEmpty}}e r
(}}r s
organizationIn	}}s Å
.
}}Å Ç
User
}}Ç Ü
.
}}Ü á
Fullname
}}á è
)
}}è ê
)
}}ê ë
{~~ 
var 
filter 
=  
Builders! )
<) *
Organization* 6
>6 7
.7 8
Filter8 >
.> ?
Eq? A
(A B
$strB G
,G H
idI K
)K L
;L M
var
ÄÄ 
update
ÄÄ 
=
ÄÄ  
Builders
ÄÄ! )
<
ÄÄ) *
Organization
ÄÄ* 6
>
ÄÄ6 7
.
ÄÄ7 8
Update
ÄÄ8 >
.
ÄÄ> ?
Set
ÄÄ? B
(
ÄÄB C
$str
ÄÄC R
,
ÄÄR S
organizationIn
ÄÄT b
.
ÄÄb c
User
ÄÄc g
.
ÄÄg h
Fullname
ÄÄh p
)
ÄÄp q
;
ÄÄq r
_organizations
ÇÇ "
.
ÇÇ" #
	UpdateOne
ÇÇ# ,
(
ÇÇ, -
filter
ÇÇ- 3
,
ÇÇ3 4
update
ÇÇ5 ;
)
ÇÇ; <
;
ÇÇ< =
}
ÉÉ 
if
ÜÜ 
(
ÜÜ 
(
ÜÜ "
existingOrganization
ÜÜ )
.
ÜÜ) *
User
ÜÜ* .
.
ÜÜ. /
Username
ÜÜ/ 7
!=
ÜÜ8 :
organizationIn
ÜÜ; I
.
ÜÜI J
User
ÜÜJ N
.
ÜÜN O
Username
ÜÜO W
)
ÜÜW X
&&
ÜÜY [
!
ÜÜ\ ]
string
ÜÜ] c
.
ÜÜc d
IsNullOrEmpty
ÜÜd q
(
ÜÜq r
organizationInÜÜr Ä
.ÜÜÄ Å
UserÜÜÅ Ö
.ÜÜÖ Ü
UsernameÜÜÜ é
)ÜÜé è
)ÜÜè ê
{
áá 
var
àà 
filter
àà 
=
àà  
Builders
àà! )
<
àà) *
Organization
àà* 6
>
àà6 7
.
àà7 8
Filter
àà8 >
.
àà> ?
Eq
àà? A
(
ààA B
$str
ààB G
,
ààG H
id
ààI K
)
ààK L
;
ààL M
var
ââ 
update
ââ 
=
ââ  
Builders
ââ! )
<
ââ) *
Organization
ââ* 6
>
ââ6 7
.
ââ7 8
Update
ââ8 >
.
ââ> ?
Set
ââ? B
(
ââB C
$str
ââC R
,
ââR S
organizationIn
ââT b
.
ââb c
User
ââc g
.
ââg h
Username
ââh p
)
ââp q
;
ââq r
_organizations
ãã "
.
ãã" #
	UpdateOne
ãã# ,
(
ãã, -
filter
ãã- 3
,
ãã3 4
update
ãã5 ;
)
ãã; <
;
ãã< =
}
åå 
if
èè 
(
èè 
(
èè "
existingOrganization
èè )
.
èè) *
User
èè* .
.
èè. /
Email
èè/ 4
!=
èè5 7
organizationIn
èè8 F
.
èèF G
User
èèG K
.
èèK L
Email
èèL Q
)
èèQ R
&&
èèS U
!
èèV W
string
èèW ]
.
èè] ^
IsNullOrEmpty
èè^ k
(
èèk l
organizationIn
èèl z
.
èèz {
User
èè{ 
.èè Ä
EmailèèÄ Ö
)èèÖ Ü
)èèÜ á
{
êê 
var
ëë 
filter
ëë 
=
ëë  
Builders
ëë! )
<
ëë) *
Organization
ëë* 6
>
ëë6 7
.
ëë7 8
Filter
ëë8 >
.
ëë> ?
Eq
ëë? A
(
ëëA B
$str
ëëB G
,
ëëG H
id
ëëI K
)
ëëK L
;
ëëL M
var
íí 
update
íí 
=
íí  
Builders
íí! )
<
íí) *
Organization
íí* 6
>
íí6 7
.
íí7 8
Update
íí8 >
.
íí> ?
Set
íí? B
(
ííB C
$str
ííC O
,
ííO P
organizationIn
ííQ _
.
íí_ `
User
íí` d
.
ííd e
Email
ííe j
)
ííj k
;
íík l
_organizations
îî "
.
îî" #
	UpdateOne
îî# ,
(
îî, -
filter
îî- 3
,
îî3 4
update
îî5 ;
)
îî; <
;
îî< =
}
ïï 
if
òò 
(
òò 
(
òò "
existingOrganization
òò )
.
òò) *
User
òò* .
.
òò. /

ContactNum
òò/ 9
!=
òò: <
organizationIn
òò= K
.
òòK L
User
òòL P
.
òòP Q

ContactNum
òòQ [
)
òò[ \
&&
òò] _
!
òò` a
string
òòa g
.
òòg h
IsNullOrEmpty
òòh u
(
òòu v
organizationInòòv Ñ
.òòÑ Ö
UseròòÖ â
.òòâ ä

ContactNumòòä î
)òòî ï
)òòï ñ
{
ôô 
var
öö 
filter
öö 
=
öö  
Builders
öö! )
<
öö) *
Organization
öö* 6
>
öö6 7
.
öö7 8
Filter
öö8 >
.
öö> ?
Eq
öö? A
(
ööA B
$str
ööB G
,
ööG H
id
ööI K
)
ööK L
;
ööL M
var
õõ 
update
õõ 
=
õõ  
Builders
õõ! )
<
õõ) *
Organization
õõ* 6
>
õõ6 7
.
õõ7 8
Update
õõ8 >
.
õõ> ?
Set
õõ? B
(
õõB C
$str
õõC T
,
õõT U
organizationIn
õõV d
.
õõd e
User
õõe i
.
õõi j

ContactNum
õõj t
)
õõt u
;
õõu v
_organizations
ùù "
.
ùù" #
	UpdateOne
ùù# ,
(
ùù, -
filter
ùù- 3
,
ùù3 4
update
ùù5 ;
)
ùù; <
;
ùù< =
}
ûû 
}
üü 
return
°° 
organizationIn
°° !
;
°°! "
}
§§ 	
public
¶¶ 
void
¶¶ .
 UpdatePlantingTeamInOrganization
¶¶ 4
(
¶¶4 5
string
¶¶5 ;
id
¶¶< >
,
¶¶> ?
Organization
¶¶@ L
organizationIn
¶¶M [
)
¶¶[ \
{
ßß 	
var
®® "
existingOrganization
®® $
=
®®% &
_organizations
®®' 5
.
®®5 6
Find
®®6 :
<
®®: ;
Organization
®®; G
>
®®G H
(
®®H I
organization
®®I U
=>
®®V X
organization
®®Y e
.
®®e f
OrgId
®®f k
==
®®l n
id
®®o q
)
®®q r
.
®®r s
FirstOrDefault®®s Å
(®®Å Ç
)®®Ç É
;®®É Ñ
if
™™ 
(
™™ "
existingOrganization
™™ $
==
™™% '
null
™™( ,
)
™™, -
{
´´ 
_organizations
¨¨ 
.
¨¨ 
	InsertOne
¨¨ (
(
¨¨( )
organizationIn
¨¨) 7
)
¨¨7 8
;
¨¨8 9
}
≠≠ 
if
∞∞ 
(
∞∞ 
organizationIn
∞∞ 
.
∞∞ 
PlantingTeamIds
∞∞ .
.
∞∞. /
Count
∞∞/ 4
>
∞∞5 6
$num
∞∞7 8
)
∞∞8 9
{
±± 
var
≤≤ 
filter
≤≤ 
=
≤≤ 
Builders
≤≤ %
<
≤≤% &
Organization
≤≤& 2
>
≤≤2 3
.
≤≤3 4
Filter
≤≤4 :
.
≤≤: ;
Eq
≤≤; =
(
≤≤= >
$str
≤≤> C
,
≤≤C D
id
≤≤E G
)
≤≤G H
;
≤≤H I
var
≥≥ 
update
≥≥ 
=
≥≥ 
Builders
≥≥ %
<
≥≥% &
Organization
≥≥& 2
>
≥≥2 3
.
≥≥3 4
Update
≥≥4 :
.
≥≥: ;
Set
≥≥; >
(
≥≥> ?
$str
≥≥? P
,
≥≥P Q
organizationIn
≥≥R `
.
≥≥` a
PlantingTeamIds
≥≥a p
)
≥≥p q
;
≥≥q r
_organizations
µµ 
.
µµ 
	UpdateOne
µµ (
(
µµ( )
filter
µµ) /
,
µµ/ 0
update
µµ1 7
)
µµ7 8
;
µµ8 9
}
∂∂ 
if
ππ 
(
ππ 
organizationIn
ππ 
.
ππ 
PlantingTeamIds
ππ .
.
ππ. /
Count
ππ/ 4
==
ππ5 7
$num
ππ8 9
&&
ππ: <
organizationIn
ππ= K
.
ππK L
PlantingTeamIds
ππL [
!=
ππ\ ^
null
ππ_ c
)
ππc d
{
∫∫ 
var
ªª 
filter
ªª 
=
ªª 
Builders
ªª %
<
ªª% &
Organization
ªª& 2
>
ªª2 3
.
ªª3 4
Filter
ªª4 :
.
ªª: ;
Eq
ªª; =
(
ªª= >
$str
ªª> C
,
ªªC D
id
ªªE G
)
ªªG H
;
ªªH I
var
ºº 
update
ºº 
=
ºº 
Builders
ºº %
<
ºº% &
Organization
ºº& 2
>
ºº2 3
.
ºº3 4
Update
ºº4 :
.
ºº: ;
Unset
ºº; @
(
ºº@ A
$str
ººA R
)
ººR S
;
ººS T
_organizations
ææ 
.
ææ 
	UpdateOne
ææ (
(
ææ( )
filter
ææ) /
,
ææ/ 0
update
ææ1 7
)
ææ7 8
;
ææ8 9
}
øø 
}
¿¿ 	
}
¡¡ 
}¬¬ ú
NC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\OrderService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class 
OrderService 
: 
IOrderService  -
{ 
private		 
readonly		 
IMongoCollection		 )
<		) *
Order		* /
>		/ 0
_order		1 7
;		7 8
public 
OrderService 
( $
IOrderCollectionSettings 4
settings5 =
,= >"
IMongoDatabaseSettings? U
dbV X
,X Y
IMongoClientZ f
mongoClientg r
)r s
{ 	
var 
database 
= 
mongoClient &
.& '
GetDatabase' 2
(2 3
db3 5
.5 6
DatabaseName6 B
)B C
;C D
_order 
= 
database 
. 
GetCollection +
<+ ,
Order, 1
>1 2
(2 3
settings3 ;
.; <
OrderCollectionName< O
)O P
;P Q
} 	
public 
Order 
AddOrder 
( 
Order #
order$ )
)) *
{ 	
_order 
. 
	InsertOne 
( 
order "
)" #
;# $
return 
order 
; 
} 	
public 
List 
< 
Order 
> 
GetAllOrders '
(' (
)( )
{ 	
var 

listOrders 
= 
_order #
.# $
Find$ (
(( )
order) .
=>/ 1
true2 6
)6 7
.7 8
ToList8 >
(> ?
)? @
;@ A
return 

listOrders 
; 
} 	
public 
List 
< 
Order 
> 
GetAllOrdersByOrgID .
(. /
string/ 5
orgId6 ;
); <
{   	
var!! 
filter!! 
=!! 
Builders!! !
<!!! "
Order!!" '
>!!' (
.!!( )
Filter!!) /
.!!/ 0
	ElemMatch!!0 9
(!!9 :
order!!: ?
=>!!@ B
order!!C H
.!!H I
PackageDetails!!I W
,!!W X
pd!!Y [
=>!!\ ^
pd!!_ a
.!!a b
Package!!b i
.!!i j
OrgId!!j o
==!!p r
orgId!!s x
)!!x y
;!!y z
var"" 

listOrders"" 
="" 
_order"" #
.""# $
Find""$ (
(""( )
filter"") /
)""/ 0
.""0 1
ToList""1 7
(""7 8
)""8 9
;""9 :
return$$ 

listOrders$$ 
;$$ 
}%% 	
public'' 
List'' 
<'' 
Order'' 
>''  
GetAllOrdersByTeamID'' /
(''/ 0
string''0 6
teamId''7 =
)''= >
{(( 	
var)) 

listOrders)) 
=)) 
_order)) #
.))# $
Find))$ (
())( )
order))) .
=>))/ 1
order))2 7
.))7 8
TeamId))8 >
==))? A
teamId))B H
)))H I
.))I J
ToList))J P
())P Q
)))Q R
;))R S
return++ 

listOrders++ 
;++ 
},, 	
public.. 
Order.. 
GetOrderByOrderId.. &
(..& '
string..' -
orderId... 5
)..5 6
{// 	
var00 
getOrder00 
=00 
_order00 !
.00! "
Find00" &
<00& '
Order00' ,
>00, -
(00- .
order00. 3
=>004 6
order007 <
.00< =
OrderId00= D
==00E G
orderId00H O
)00O P
.00P Q
FirstOrDefault00Q _
(00_ `
)00` a
;00a b
return22 
getOrder22 
;22 
}33 	
public55 
void55 
DeleteOrderByOrgId55 &
(55& '
string55' -
orgId55. 3
)553 4
{66 	
var88 
filter88 
=88 
Builders88 !
<88! "
Order88" '
>88' (
.88( )
Filter88) /
.88/ 0
	ElemMatch880 9
(889 :
order88: ?
=>88@ B
order88C H
.88H I
PackageDetails88I W
,88W X
pd88Y [
=>88\ ^
pd88_ a
.88a b
Package88b i
.88i j
OrgId88j o
==88p r
orgId88s x
)88x y
;88y z
_order99 
.99 

DeleteMany99 
(99 
filter99 $
)99$ %
;99% &
}:: 	
public<< 
void<<  
DeleteOrderByOrderId<< (
(<<( )
string<<) /
orderId<<0 7
)<<7 8
{== 	
_order>> 
.>> 
	DeleteOne>> 
(>> 
order>> "
=>>># %
order>>& +
.>>+ ,
OrderId>>, 3
==>>4 6
orderId>>7 >
)>>> ?
;>>? @
}?? 	
publicBB 
voidBB  
UpdateOrderByOrderIdBB (
(BB( )
stringBB) /
orderIdBB0 7
,BB7 8
OrderBB9 >
orderInBB? F
)BBF G
{CC 	
varDD 
existingOrderDD 
=DD 
_orderDD  &
.DD& '
FindDD' +
<DD+ ,
OrderDD, 1
>DD1 2
(DD2 3
orderDD3 8
=>DD9 ;
orderDD< A
.DDA B
OrderIdDDB I
==DDJ L
orderIdDDM T
)DDT U
.DDU V
FirstOrDefaultDDV d
(DDd e
)DDe f
;DDf g
ifGG 
(GG 
existingOrderGG 
.GG 
OrderStatusGG )
!=GG* ,
orderInGG- 4
.GG4 5
OrderStatusGG5 @
)GG@ A
{HH 
varII 
filterII 
=II 
BuildersII %
<II% &
OrderII& +
>II+ ,
.II, -
FilterII- 3
.II3 4
EqII4 6
(II6 7
$strII7 <
,II< =
orderIdII> E
)IIE F
;IIF G
varJJ 
updateJJ 
=JJ 
BuildersJJ %
<JJ% &
OrderJJ& +
>JJ+ ,
.JJ, -
UpdateJJ- 3
.JJ3 4
SetJJ4 7
(JJ7 8
$strJJ8 E
,JJE F
orderInJJG N
.JJN O
OrderStatusJJO Z
)JJZ [
;JJ[ \
_orderLL 
.LL 
	UpdateOneLL  
(LL  !
filterLL! '
,LL' (
updateLL) /
)LL/ 0
;LL0 1
}MM 
}NN 	
publicQQ 
voidQQ 
AssignTeamToOrderQQ %
(QQ% &
stringQQ& ,
orderIdQQ- 4
,QQ4 5
stringQQ6 <
teamIdQQ= C
,QQC D
OrderTrackingQQE R
orderTrackingQQS `
)QQ` a
{RR 	
varSS 
filterSS 
=SS 
BuildersSS !
<SS! "
OrderSS" '
>SS' (
.SS( )
FilterSS) /
.SS/ 0
EqSS0 2
(SS2 3
$strSS3 8
,SS8 9
orderIdSS: A
)SSA B
;SSB C
varTT 
updateTT 
=TT 
BuildersTT !
<TT! "
OrderTT" '
>TT' (
.TT( )
UpdateTT) /
.TT/ 0
SetTT0 3
(TT3 4
$strTT4 <
,TT< =
teamIdTT> D
)TTD E
;TTE F
_orderVV 
.VV 
	UpdateOneVV 
(VV 
filterVV #
,VV# $
updateVV% +
)VV+ ,
;VV, -
varYY 
existingOrderYY 
=YY 
_orderYY  &
.YY& '
FindYY' +
<YY+ ,
OrderYY, 1
>YY1 2
(YY2 3
orderYY3 8
=>YY9 ;
orderYY< A
.YYA B
OrderIdYYB I
==YYJ L
orderIdYYM T
)YYT U
.YYU V
FirstOrDefaultYYV d
(YYd e
)YYe f
;YYf g
existingOrderZZ 
.ZZ 
OrderTrackingZZ '
.ZZ' (
AddZZ( +
(ZZ+ ,
orderTrackingZZ, 9
)ZZ9 :
;ZZ: ;
var\\ 
filter2\\ 
=\\ 
Builders\\ "
<\\" #
Order\\# (
>\\( )
.\\) *
Filter\\* 0
.\\0 1
Eq\\1 3
(\\3 4
$str\\4 9
,\\9 :
orderId\\; B
)\\B C
;\\C D
var]] 
update2]] 
=]] 
Builders]] "
<]]" #
Order]]# (
>]]( )
.]]) *
Update]]* 0
.]]0 1
Set]]1 4
(]]4 5
$str]]5 D
,]]D E
existingOrder]]F S
.]]S T
OrderTracking]]T a
)]]a b
;]]b c
_order__ 
.__ 
	UpdateOne__ 
(__ 
filter2__ $
,__$ %
update2__& -
)__- .
;__. /
}`` 	
publiccc 
voidcc 
CompleteOrdercc !
(cc! "
Ordercc" '
orderIncc( /
)cc/ 0
{dd 	
varee 
existingOrderee 
=ee 
_orderee  &
.ee& '
Findee' +
<ee+ ,
Orderee, 1
>ee1 2
(ee2 3
orderee3 8
=>ee9 ;
orderee< A
.eeA B
OrderIdeeB I
==eeJ L
orderIneeM T
.eeT U
OrderIdeeU \
)ee\ ]
.ee] ^
FirstOrDefaultee^ l
(eel m
)eem n
;een o
ifhh 
(hh 
existingOrderhh 
.hh 

OrderImagehh (
!=hh) +
orderInhh, 3
.hh3 4

OrderImagehh4 >
)hh> ?
{ii 
varjj 
filterjj 
=jj 
Buildersjj %
<jj% &
Orderjj& +
>jj+ ,
.jj, -
Filterjj- 3
.jj3 4
Eqjj4 6
(jj6 7
$strjj7 <
,jj< =
orderInjj> E
.jjE F
OrderIdjjF M
)jjM N
;jjN O
varkk 
updatekk 
=kk 
Builderskk %
<kk% &
Orderkk& +
>kk+ ,
.kk, -
Updatekk- 3
.kk3 4
Setkk4 7
(kk7 8
$strkk8 B
,kkB C
orderInkkD K
.kkK L

OrderImagekkL V
)kkV W
;kkW X
_orderll 
.ll 
	UpdateOnell  
(ll  !
filterll! '
,ll' (
updatell) /
)ll/ 0
;ll0 1
}mm 
ifpp 
(pp 
existingOrderpp 
.pp 
OrderCoordspp )
!=pp* ,
orderInpp- 4
.pp4 5
OrderCoordspp5 @
)pp@ A
{qq 
varrr 
filterrr 
=rr 
Buildersrr %
<rr% &
Orderrr& +
>rr+ ,
.rr, -
Filterrr- 3
.rr3 4
Eqrr4 6
(rr6 7
$strrr7 <
,rr< =
orderInrr> E
.rrE F
OrderIdrrF M
)rrM N
;rrN O
varss 
updatess 
=ss 
Buildersss %
<ss% &
Orderss& +
>ss+ ,
.ss, -
Updatess- 3
.ss3 4
Setss4 7
(ss7 8
$strss8 E
,ssE F
orderInssG N
.ssN O
OrderCoordsssO Z
)ssZ [
;ss[ \
_ordertt 
.tt 
	UpdateOnett  
(tt  !
filtertt! '
,tt' (
updatett) /
)tt/ 0
;tt0 1
}uu 
existingOrderxx 
.xx 
OrderTrackingxx '
.xx' (
Addxx( +
(xx+ ,
orderInxx, 3
.xx3 4
OrderTrackingxx4 A
[xxA B
$numxxB C
]xxC D
)xxD E
;xxE F
varzz 
filter2zz 
=zz 
Builderszz "
<zz" #
Orderzz# (
>zz( )
.zz) *
Filterzz* 0
.zz0 1
Eqzz1 3
(zz3 4
$strzz4 9
,zz9 :
orderInzz; B
.zzB C
OrderIdzzC J
)zzJ K
;zzK L
var{{ 
update2{{ 
={{ 
Builders{{ "
<{{" #
Order{{# (
>{{( )
.{{) *
Update{{* 0
.{{0 1
Set{{1 4
({{4 5
$str{{5 D
,{{D E
existingOrder{{F S
.{{S T
OrderTracking{{T a
){{a b
;{{b c
_order}} 
.}} 
	UpdateOne}} 
(}} 
filter2}} $
,}}$ %
update2}}& -
)}}- .
;}}. /
}~~ 	
public
ÅÅ 
string
ÅÅ 
EmailOrderCreated
ÅÅ '
(
ÅÅ' (
string
ÅÅ( .
custName
ÅÅ/ 7
,
ÅÅ7 8
string
ÅÅ9 ?
id
ÅÅ@ B
,
ÅÅB C
double
ÅÅD J

totalPrice
ÅÅK U
,
ÅÅU V
int
ÅÅW Z
	totalTree
ÅÅ[ d
,
ÅÅd e
Order
ÅÅf k
order
ÅÅl q
)
ÅÅq r
{
ÇÇ 	
string
ÉÉ 
body
ÉÉ 
=
ÉÉ 
$str
ÉÉ A
+
ÉÉB C
custName
ÉÉD L
+
ÉÉM N
$str
ÉÉO V
;
ÉÉV W
body
ÑÑ 
+=
ÑÑ 
$str
ÑÑ I
+
ÑÑJ K
id
ÑÑL N
+
ÑÑO P
$strÑÑQ ñ
;ÑÑñ ó
body
áá 
+=
áá 
$str
áá m
;
áám n
body
àà 
+=
àà 
$stràà õ
;ààõ ú
foreach
ãã 
(
ãã 
var
ãã 
packageDetail
ãã &
in
ãã' )
order
ãã* /
.
ãã/ 0
PackageDetails
ãã0 >
)
ãã> ?
{
åå 
body
çç 
+=
çç 
$str
çç 
;
çç 
body
éé 
+=
éé 
$str
éé 4
+
éé5 6
packageDetail
éé7 D
.
ééD E
Package
ééE L
.
ééL M
PackName
ééM U
+
ééV W
$str
ééX _
;
éé_ `
body
èè 
+=
èè 
$str
èè 4
+
èè5 6
packageDetail
èè7 D
.
èèD E
Quantity
èèE M
+
èèN O
$str
èèP W
;
èèW X
body
êê 
+=
êê 
$str
êê 7
+
êê8 9
(
êê: ;
packageDetail
êê; H
.
êêH I
Package
êêI P
.
êêP Q
	PackPrice
êêQ Z
*
êê[ \
packageDetail
êê] j
.
êêj k
Quantity
êêk s
)
êês t
+
êêu v
$str
êêw ~
;
êê~ 
body
ëë 
+=
ëë 
$str
ëë 
;
ëë  
}
íí 
body
îî 
+=
îî 
$str
îî 
;
îî 
body
óó 
+=
óó 
$str
óó F
+
óóG H

totalPrice
óóI S
+
óóT U
$str
óóV \
;
óó\ ]
body
òò 
+=
òò 
$str
òò M
+
òòN O
	totalTree
òòP Y
+
òòZ [
$str
òò\ b
;
òòb c
body
ôô 
+=
ôô 
$str
ôô V
+
ôôW X
id
ôôY [
+
ôô\ ]
$str
ôô^ d
;
ôôd e
body
öö 
+=
öö 
$str
öö T
;
ööT U
body
õõ 
+=
õõ 
$str
õõ @
;
õõ@ A
body
úú 
+=
úú 
$str
úú q
;
úúq r
return
ûû 
body
ûû 
;
ûû 
}
†† 	
}
°° 
}¢¢ Ê
QC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\IStudentService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface 
IStudentService $
{ 
List 
< 
Student 
> 
Get 
( 
) 
; 
Student 
Get 
( 
string 
id 
) 
; 
Student		 
Create		 
(		 
Student		 
student		 &
)		& '
;		' (
void

 
Update

 
(

 
string

 
id

 
,

 
Student

 &
	studentIn

' 0
)

0 1
;

1 2
void 
Remove 
( 
string 
id 
) 
; 
} 
} û
VC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\IPlantingTeamService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface  
IPlantingTeamService )
{ 
List 
< 
PlantingTeam 
> 
GetAllPlantingTeams .
(. /
)/ 0
;0 1
List 
< 
PlantingTeam 
> 
GetPlantingTeams +
(+ ,
string, 2
orgId3 8
)8 9
;9 :
PlantingTeam		 
GetPlantingTeam		 $
(		$ %
string		% +
id		, .
)		. /
;		/ 0
PlantingTeam

 
CreatePlantingTeam

 '
(

' (
PlantingTeam

( 4
plantingTeam

5 A
)

A B
;

B C
void 
UpdatePlantingTeam 
(  
string  &
id' )
,) *
PlantingTeam+ 7
plantingTeamIn8 F
)F G
;G H
void 6
*UpdateIsLeaderPlantingMemberInPlantingTeam 7
(7 8
string8 >
teamId? E
,E F
stringG M
memberIdN V
,V W
boolX \
isLeader] e
)e f
;f g
void 
RemovePlantingTeam 
(  
string  &
id' )
)) *
;* +
} 
} ‡
PC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\IRefundService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface 
IRefundService #
{ 
List 
< 
Refund 
> 
GetAllRefunds "
(" #
)# $
;$ %
List 
< 
Refund 
>  
GetAllRefundsByOrgID )
() *
string* 0
orgId1 6
)6 7
;7 8
Refund		 
	AddRefund		 
(		 
Refund		 
refund		  &
)		& '
;		' (
void

 (
UpdateRefundStatusByRefundId

 )
(

) *
string

* 0
refundId

1 9
,

9 :
Refund

; A
refundIn

B J
)

J K
;

K L
void "
DeleteRefundByRefundId #
(# $
string$ *
refundId+ 3
)3 4
;4 5
} 
} ÿ
XC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\IPlantingMemberService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface "
IPlantingMemberService +
{ 
List 
< 
PlantingMember 
> 
GetPlantingMembers /
(/ 0
)0 1
;1 2
PlantingMember 
GetPlantingMember (
(( )
string) /
id0 2
)2 3
;3 4
PlantingMember		 %
GetPlantingMemberByUserId		 0
(		0 1
string		1 7
userId		8 >
)		> ?
;		? @
PlantingMember

  
CreatePlantingMember

 +
(

+ ,
PlantingMember

, :
plantingMember

; I
)

I J
;

J K
void  
UpdatePlantingMember !
(! "
string" (
id) +
,+ ,
PlantingMember- ;
plantingMemberIn< L
)L M
;M N
void  
UpdateLeaderOrMember !
(! "
string" (
memberId) 1
,1 2
PlantingMember3 A
plantingMemberInB R
)R S
;S T
void  
RemovePlantingMember !
(! "
string" (
id) +
)+ ,
;, -
} 
} Ò

QC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\IPackageService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface 
IPackageService $
{ 
List 
< 
Package 
> 
GetAllPackages $
($ %
)% &
;& '
List		 
<		 
Package		 
>		  
GetAllPackageByOrgID		 *
(		* +
string		+ 1
orgId		2 7
)		7 8
;		8 9
Package

 
GetPackageByPackId

 "
(

" #
string

# )
packId

* 0
)

0 1
;

1 2
Package 

AddPackage 
( 
Package "
package# *
)* +
;+ ,
void !
UpdatePackageByPackId "
(" #
string# )
packId* 0
,0 1
Package2 9
	packageIn: C
)C D
;D E
void  
DeletePackageByOrgId !
(! "
string" (
orgId) .
). /
;/ 0
void !
DeletePackageByPackId "
(" #
string# )
packId* 0
)0 1
;1 2
} 
} é
VC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\IOrganizationService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface  
IOrganizationService )
{ 
List 
< 
Organization 
> 
GetOrganizations +
(+ ,
), -
;- .
Organization 
GetOrganization $
($ %
string% +
id, .
). /
;/ 0
Organization		 
CreateOrganization		 '
(		' (
Organization		( 4
organization		5 A
)		A B
;		B C
Organization

 #
GetOrganizationByUserId

 ,
(

, -
string

- 3
id

4 6
)

6 7
;

7 8
Organization 
CreateReferralCode '
(' (
string( .
id/ 1
,1 2
Organization3 ?
organizationIn@ N
)N O
;O P
Organization 
UpdateOrganization '
(' (
string( .
id/ 1
,1 2
Organization3 ?
organizationIn@ N
)N O
;O P
void ,
 UpdatePlantingTeamInOrganization -
(- .
string. 4
id5 7
,7 8
Organization9 E
organizationInF T
)T U
;U V
void 
RemoveOrganization 
(  
string  &
id' )
)) *
;* +
} 
} ˘
OC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\IOrderService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface 
IOrderService "
{ 
List 
< 
Order 
> 
GetAllOrders  
(  !
)! "
;" #
List 
< 
Order 
> 
GetAllOrdersByOrgID '
(' (
string( .
orgId/ 4
)4 5
;5 6
List		 
<		 
Order		 
>		  
GetAllOrdersByTeamID		 (
(		( )
string		) /
teamId		0 6
)		6 7
;		7 8
Order

 
GetOrderByOrderId

 
(

  
string

  &
orderId

' .
)

. /
;

/ 0
Order 
AddOrder 
( 
Order 
order "
)" #
;# $
void  
UpdateOrderByOrderId !
(! "
string" (
orderId) 0
,0 1
Order2 7
orderIn8 ?
)? @
;@ A
void 
AssignTeamToOrder 
( 
string %
orderId& -
,- .
string/ 5
teamId6 <
,< =
OrderTracking> K
orderTrackingL Y
)Y Z
;Z [
void 
CompleteOrder 
( 
Order  
orderIn! (
)( )
;) *
void 
DeleteOrderByOrgId 
(  
string  &
orgId' ,
), -
;- .
void  
DeleteOrderByOrderId !
(! "
string" (
orderId) 0
)0 1
;1 2
string 
EmailOrderCreated  
(  !
string! '
custName( 0
,0 1
string2 8
id9 ;
,; <
double= C

totalPriceD N
,N O
intP S
	totalTreeT ]
,] ^
Order_ d
ordere j
)j k
;k l
} 
} Ú
OC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\IEmailService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface 
IEmailService "
{ 
void 
	EmailUser 
( 
string 
recipientEmail ,
,, -
string. 4
subject5 <
,< =
string> D
bodyE I
)I J
;J K
void #
EmailUserWithAttachment $
($ %
string% +
recipientEmail, :
,: ;
string< B
orderIdC J
,J K
stringL R
subjectS Z
,Z [
string\ b
bodyc g
,g h
	IFormFilei r
	imageFiles |
,| }
	IFormFile	~ á
certificateFile
à ó
)
ó ò
;
ò ô
} 
} Ù
RC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\ICustomerService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface 
ICustomerService %
{ 
List 
< 
Customer 
> 
GetAllCustomers &
(& '
)' (
;( )
Customer		 
GetCustomerByCustId		 $
(		$ %
string		% +
custId		, 2
)		2 3
;		3 4
Customer 
AddCustomer 
( 
Customer %
customer& .
). /
;/ 0
void "
DeleteCustomerByCustId #
(# $
string$ *
custId+ 1
)1 2
;2 3
} 
} é
TC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\ICoordinateService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface 
ICoordinateService '
{ 
List 
< 

Coordinate 
> 
GetAllCoordinates *
(* +
)+ ,
;, -

Coordinate "
GetCoordinateByCoordId )
() *
string* 0
orderId1 8
)8 9
;9 :

Coordinate		 
AddCoordinate		  
(		  !

Coordinate		! +

coordinate		, 6
)		6 7
;		7 8
void

 %
DeleteCoordinateByCoordId

 &
(

& '
string

' -
orderId

. 5
)

5 6
;

6 7
} 
} ‡
UC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\ICertificateService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface 
ICertificateService (
{ 
public 
List 
< 
Certificates  
>  !
GetAllCertificates" 4
(4 5
)5 6
;6 7
public 
Certificates 
GetCertByOrderId ,
(, -
string- 3
orderId4 ;
); <
;< =
public		 
Certificates		 
GetCertByCertId		 +
(		+ ,
string		, 2
certId		3 9
)		9 :
;		: ;
public

 
void

 
GenerateCertificate

 '
(

' (
Certificates

( 4
certificates

5 A
)

A B
;

B C
} 
} ù
QC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\IBillingService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface 
IBillingService $
{ 
List 
< 
Billing 
> 
GetAllBillings $
($ %
)% &
;& '
Billing		 
GetBillingByBillId		 "
(		" #
string		# )
billId		* 0
)		0 1
;		1 2
Billing

 
GetBillingByOrderId

 #
(

# $
string

$ *
orderId

+ 2
)

2 3
;

3 4
Billing 

AddBilling 
( 
Billing "
billing# *
)* +
;+ ,
void $
UpdateBillingOrderStatus %
(% &
string& ,
orderId- 4
,4 5
Order6 ;
orderIn< C
)C D
;D E
void $
UpdateBillingAssignOrder %
(% &
string& ,
orderId- 4
,4 5
string6 <
teamId= C
,C D
OrderTrackingE R
orderTrackingS `
)` a
;a b
void &
UpdateBillingCompleteOrder '
(' (
string( .
orderId/ 6
,6 7
Order8 =
orderIn> E
)E F
;F G
void $
DeleteBillingByBillingId %
(% &
string& ,
	billingId- 6
)6 7
;7 8
void "
DeleteBillingByOrderId #
(# $
string$ *
orderId+ 2
)2 3
;3 4
} 
} …
NC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\IAuthService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

	interface 
IAuthService !
{ 
List 
< 
Auth 
> 
Get 
( 
) 
; 
Auth 
Get 
( 
string 
id 
) 
; 
Auth		 

GetByEmail		 
(		 
string		 
email		 $
)		$ %
;		% &
Auth

 
Create

 
(

 
Auth

 
auth

 
)

 
;

 
void 
Update 
( 
string 
id 
, 
Auth #
authIn$ *
)* +
;+ ,
void 
Remove 
( 
string 
id 
) 
; 
} 
} ™
[C:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\GeminiAI\IGeminiAIService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
.  
GeminiAI  (
{ 
public 

	interface 
IGeminiAIService %
{ 
Task 
< 
string 
> 
GetGeminiResponse &
(& '
string' -
input. 3
)3 4
;4 5
} 
} »

ZC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\GeminiAI\GeminiAIService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
.  
GeminiAI  (
{ 
public 

class 
GeminiAIService  
:! "
IGeminiAIService# 3
{ 
private 
readonly 
GeminiClient %
_geminiClient& 3
;3 4
public 
GeminiAIService 
( 
GeminiClient +
geminiClient, 8
)8 9
{ 	
_geminiClient 
= 
geminiClient (
;( )
} 	
public 
async 
Task 
< 
string  
>  !
GetGeminiResponse" 3
(3 4
string4 :
input; @
)@ A
{ 	
var 
completionResponse "
=# $
await% *
_geminiClient+ 8
.8 9
CompleteAsync9 F
(F G
inputG L
)L M
;M N
return 
completionResponse %
.% &
ToString& .
(. /
)/ 0
;0 1
} 	
} 
} ˘<
NC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\EmailService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class 
EmailService 
: 
IEmailService  -
{ 
private		 
readonly		 
IBlobService		 %
blobService		& 1
;		1 2
public 
EmailService 
( 
IBlobService (
blobService) 4
)4 5
{ 	
this 
. 
blobService 
= 
blobService *
;* +
} 	
public 
void 
	EmailUser 
( 
string $
recipientEmail% 3
,3 4
string5 ;
subject< C
,C D
stringE K
bodyL P
)P Q
{ 	
var 
message 
= 
new 
MimeMessage )
() *
)* +
;+ ,
message 
. 
From 
. 
Add 
( 
new  
MailboxAddress! /
(/ 0
$str0 8
,8 9
$str: P
)P Q
)Q R
;R S
message 
. 
To 
. 
Add 
( 
new 
MailboxAddress -
(- .
$str. 0
,0 1
recipientEmail2 @
)@ A
)A B
;B C
message 
. 
Subject 
= 
subject %
;% &
var 
bodyBuilder 
= 
new !
BodyBuilder" -
{ 
HtmlBody 
= 
body 
} 
; 
message 
. 
Body 
= 
bodyBuilder &
.& '
ToMessageBody' 4
(4 5
)5 6
;6 7
using 
( 
var 
client 
= 
new  #

SmtpClient$ .
(. /
)/ 0
)0 1
{ 
client 
. 
Connect 
( 
$str /
,/ 0
$num1 4
,4 5
false6 ;
); <
;< =
client 
. 
Authenticate #
(# $
$str$ :
,: ;
$str< N
)N O
;O P
client   
.   
Send   
(   
message   #
)  # $
;  $ %
client!! 
.!! 

Disconnect!! !
(!!! "
true!!" &
)!!& '
;!!' (
}"" 
}$$ 	
public&& 
void&& #
EmailUserWithAttachment&& +
(&&+ ,
string&&, 2
recipientEmail&&3 A
,&&A B
string&&C I
orderId&&J Q
,&&Q R
string&&S Y
subject&&Z a
,&&a b
string&&c i
body&&j n
,&&n o
	IFormFile&&p y
	imageFile	&&z É
,
&&É Ñ
	IFormFile
&&Ö é
certificateFile
&&è û
)
&&û ü
{'' 	
var(( 
message(( 
=(( 
new(( 
MimeMessage(( )
((() *
)((* +
;((+ ,
message)) 
.)) 
From)) 
.)) 
Add)) 
()) 
new))  
MailboxAddress))! /
())/ 0
$str))0 8
,))8 9
$str)): P
)))P Q
)))Q R
;))R S
message** 
.** 
To** 
.** 
Add** 
(** 
new** 
MailboxAddress** -
(**- .
$str**. 0
,**0 1
recipientEmail**2 @
)**@ A
)**A B
;**B C
message++ 
.++ 
Subject++ 
=++ 
subject++ %
;++% &
var.. 
bodyBuilder.. 
=.. 
new.. !
BodyBuilder.." -
(..- .
)... /
;../ 0
bodyBuilder// 
.// 
TextBody//  
=//! "
body//# '
;//' (
var22 
fileExtension22 
=22 
Path22  $
.22$ %
GetExtension22% 1
(221 2
	imageFile222 ;
.22; <
FileName22< D
)22D E
;22E F
if55 
(55 
	imageFile55 
!=55 
null55 !
&&55" $
	imageFile55% .
.55. /
Length55/ 5
>556 7
$num558 9
)559 :
{66 
using77 
(77 
var77 
imageStream77 &
=77' (
	imageFile77) 2
.772 3
OpenReadStream773 A
(77A B
)77B C
)77C D
{88 
imageStream99 
.99  
Position99  (
=99) *
$num99+ ,
;99, -
bodyBuilder:: 
.::  
Attachments::  +
.::+ ,
Add::, /
(::/ 0
$"::0 2
{::2 3
orderId::3 :
}::: ;
$str::; A
{::A B
fileExtension::B O
}::O P
"::P Q
,::Q R
imageStream::S ^
,::^ _
ContentType::` k
.::k l
Parse::l q
(::q r
	imageFile::r {
.::{ |
ContentType	::| á
)
::á à
)
::à â
;
::â ä
};; 
}<< 
if?? 
(?? 
certificateFile?? 
!=??  "
null??# '
&&??( *
certificateFile??+ :
.??: ;
Length??; A
>??B C
$num??D E
)??E F
{@@ 
usingAA 
(AA 
varAA 

certStreamAA %
=AA& '
certificateFileAA( 7
.AA7 8
OpenReadStreamAA8 F
(AAF G
)AAG H
)AAH I
{BB 

certStreamCC 
.CC 
PositionCC '
=CC( )
$numCC* +
;CC+ ,
bodyBuilderDD 
.DD  
AttachmentsDD  +
.DD+ ,
AddDD, /
(DD/ 0
$"DD0 2
{DD2 3
orderIdDD3 :
}DD: ;
$strDD; D
"DDD E
,DDE F

certStreamDDG Q
,DDQ R
ContentTypeDDS ^
.DD^ _
ParseDD_ d
(DDd e
certificateFileDDe t
.DDt u
ContentType	DDu Ä
)
DDÄ Å
)
DDÅ Ç
;
DDÇ É
}EE 
}FF 
messageHH 
.HH 
BodyHH 
=HH 
bodyBuilderHH &
.HH& '
ToMessageBodyHH' 4
(HH4 5
)HH5 6
;HH6 7
usingJJ 
(JJ 
varJJ 
clientJJ 
=JJ 
newJJ  #

SmtpClientJJ$ .
(JJ. /
)JJ/ 0
)JJ0 1
{KK 
clientLL 
.LL 
ConnectLL 
(LL 
$strLL /
,LL/ 0
$numLL1 4
,LL4 5
falseLL6 ;
)LL; <
;LL< =
clientMM 
.MM 
AuthenticateMM #
(MM# $
$strMM$ :
,MM: ;
$strMM< N
)MMN O
;MMO P
clientNN 
.NN 
SendNN 
(NN 
messageNN #
)NN# $
;NN$ %
clientOO 
.OO 

DisconnectOO !
(OO! "
trueOO" &
)OO& '
;OO' (
}PP 
}QQ 	
}SS 
}TT ≥
QC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\CustomerService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class 
CustomerService  
:! "
ICustomerService# 3
{ 
private		 
readonly		 
IMongoCollection		 )
<		) *
Customer		* 2
>		2 3

_customers		4 >
;		> ?
public 
CustomerService 
( '
ICustomerCollectionSettings :
settings; C
,C D"
IMongoDatabaseSettingsE [
db\ ^
,^ _
IMongoClient` l
mongoClientm x
)x y
{ 	
var 
database 
= 
mongoClient &
.& '
GetDatabase' 2
(2 3
db3 5
.5 6
DatabaseName6 B
)B C
;C D

_customers 
= 
database !
.! "
GetCollection" /
</ 0
Customer0 8
>8 9
(9 :
settings: B
.B C"
CustomerCollectionNameC Y
)Y Z
;Z [
} 	
public 
List 
< 
Customer 
> 
GetAllCustomers -
(- .
). /
{ 	
return 

_customers 
. 
Find "
<" #
Customer# +
>+ ,
(, -
customer- 5
=>6 8
true9 =
)= >
.> ?
ToList? E
(E F
)F G
;G H
} 	
public   
Customer   
GetCustomerByCustId   +
(  + ,
string  , 2
custId  3 9
)  9 :
{!! 	
return"" 

_customers"" 
."" 
Find"" "
<""" #
Customer""# +
>""+ ,
("", -
customer""- 5
=>""6 8
customer""9 A
.""A B
CustId""B H
==""I K
custId""L R
)""R S
.""S T
FirstOrDefault""T b
(""b c
)""c d
;""d e
}## 	
public%% 
Customer%% 
AddCustomer%% #
(%%# $
Customer%%$ ,
customer%%- 5
)%%5 6
{&& 	

_customers'' 
.'' 
	InsertOne''  
(''  !
customer''! )
)'') *
;''* +
return(( 
customer(( 
;(( 
})) 	
public++ 
void++ "
DeleteCustomerByCustId++ *
(++* +
string+++ 1
custId++2 8
)++8 9
{,, 	

_customers-- 
.-- 
	DeleteOne--  
(--  !
customer--! )
=>--* ,
customer--- 5
.--5 6
CustId--6 <
==--= ?
custId--@ F
)--F G
;--G H
}.. 	
}// 
}00 ç
SC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\CoordinateService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class 
CoordinateService "
:# $
ICoordinateService% 7
{ 
private		 
readonly		 
IMongoCollection		 )
<		) *

Coordinate		* 4
>		4 5
_coordinate		6 A
;		A B
public 
CoordinateService  
(  !)
ICoordinateCollectionSettings! >
settings? G
,G H"
IMongoDatabaseSettingsI _
db` b
,b c
IMongoClientd p
mongoClientq |
)| }
{ 	
var 
database 
= 
mongoClient &
.& '
GetDatabase' 2
(2 3
db3 5
.5 6
DatabaseName6 B
)B C
;C D
_coordinate 
= 
database "
." #
GetCollection# 0
<0 1

Coordinate1 ;
>; <
(< =
settings= E
.E F$
CoordinateCollectionNameF ^
)^ _
;_ `
} 	
public 
List 
< 

Coordinate 
> 
GetAllCoordinates  1
(1 2
)2 3
{ 	
var 
listCoordinates 
=  !
_coordinate" -
.- .
Find. 2
(2 3

coordinate3 =
=>> @
trueA E
)E F
.F G
ToListG M
(M N
)N O
;O P
return 
listCoordinates "
;" #
} 	
public 

Coordinate "
GetCoordinateByCoordId 0
(0 1
string1 7
coordId8 ?
)? @
{ 	
var 
getCoordinate 
= 
_coordinate  +
.+ ,
Find, 0
<0 1

Coordinate1 ;
>; <
(< =

coordinate= G
=>H J

coordinateK U
.U V
CoordIdV ]
==^ `
coordIda h
)h i
.i j
FirstOrDefaultj x
(x y
)y z
;z {
return 
getCoordinate  
;  !
} 	
public 

Coordinate 
AddCoordinate '
(' (

Coordinate( 2

coordinate3 =
)= >
{   	
_coordinate!! 
.!! 
	InsertOne!! !
(!!! "

coordinate!!" ,
)!!, -
;!!- .
return## 

coordinate## 
;## 
}$$ 	
public&& 
void&& %
DeleteCoordinateByCoordId&& -
(&&- .
string&&. 4
coordId&&5 <
)&&< =
{'' 	
_coordinate(( 
.(( 
	DeleteOne(( !
(((! "

coordinate((" ,
=>((- /

coordinate((0 :
.((: ;
CoordId((; B
==((C E
coordId((F M
)((M N
;((N O
})) 	
},, 
}-- ¨
TC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\CertificateService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class 
CertificateService #
:$ %
ICertificateService& 9
{ 
private		 
readonly		 
IMongoCollection		 )
<		) *
Certificates		* 6
>		6 7
_certificates		8 E
;		E F
public 
CertificateService !
(! "+
ICertificatesCollectionSettings" A
settingsB J
,J K"
IMongoDatabaseSettingsL b
dbc e
,e f
IMongoClientg s
mongoClientt 
)	 Ä
{ 	
var 
database 
= 
mongoClient &
.& '
GetDatabase' 2
(2 3
db3 5
.5 6
DatabaseName6 B
)B C
;C D
_certificates 
= 
database $
.$ %
GetCollection% 2
<2 3
Certificates3 ?
>? @
(@ A
settingsA I
.I J&
CertificatesCollectionNameJ d
)d e
;e f
} 	
public 
List 
< 
Certificates  
>  !
GetAllCertificates" 4
(4 5
)5 6
{ 	
var 
listCertificates  
=! "
_certificates# 0
.0 1
Find1 5
(5 6
cert6 :
=>; =
true> B
)B C
.C D
ToListD J
(J K
)K L
;L M
return 
listCertificates #
;# $
} 	
public 
void 
GenerateCertificate '
(' (
Certificates( 4
certificate5 @
)@ A
{ 	
_certificates 
. 
	InsertOne #
(# $
certificate$ /
)/ 0
;0 1
} 	
public 
Certificates 
GetCertByCertId +
(+ ,
string, 2
certId3 9
)9 :
{ 	
var 
getCert 
= 
_certificates '
.' (
Find( ,
<, -
Certificates- 9
>9 :
(: ;
cert; ?
=>@ B
certC G
.G H
CertIdH N
==O Q
certIdR X
)X Y
.Y Z
FirstOrDefaultZ h
(h i
)i j
;j k
return!! 
getCert!! 
;!! 
}"" 	
public$$ 
Certificates$$ 
GetCertByOrderId$$ ,
($$, -
string$$- 3
orderId$$4 ;
)$$; <
{%% 	
var&& 
getCert&& 
=&& 
_certificates&& '
.&&' (
Find&&( ,
<&&, -
Certificates&&- 9
>&&9 :
(&&: ;
cert&&; ?
=>&&@ B
cert&&C G
.&&G H
OrderId&&H O
==&&P R
orderId&&S Z
)&&Z [
.&&[ \
FirstOrDefault&&\ j
(&&j k
)&&k l
;&&l m
return(( 
getCert(( 
;(( 
})) 	
}** 
}++ ¸\
PC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\BillingService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class 
BillingService 
:  !
IBillingService" 1
{		 
private

 
readonly

 
IMongoCollection

 )
<

) *
Billing

* 1
>

1 2
_billing

3 ;
;

; <
public 
BillingService 
( &
IBillingCollectionSettings 8
settings9 A
,A B"
IMongoDatabaseSettingsC Y
dbZ \
,\ ]
IMongoClient^ j
mongoClientk v
)v w
{ 	
var 
database 
= 
mongoClient &
.& '
GetDatabase' 2
(2 3
db3 5
.5 6
DatabaseName6 B
)B C
;C D
_billing 
= 
database 
.  
GetCollection  -
<- .
Billing. 5
>5 6
(6 7
settings7 ?
.? @!
BillingCollectionName@ U
)U V
;V W
} 	
public 
Billing 

AddBilling !
(! "
Billing" )
billing* 1
)1 2
{ 	
_billing 
. 
	InsertOne 
( 
billing &
)& '
;' (
return 
billing 
; 
} 	
public 
List 
< 
Billing 
> 
GetAllBillings +
(+ ,
), -
{ 	
var 
listBillings 
= 
_billing '
.' (
Find( ,
(, -
billing- 4
=>5 7
true8 <
)< =
.= >
ToList> D
(D E
)E F
;F G
return 
listBillings 
;  
} 	
public   
Billing   
GetBillingByOrderId   *
(  * +
string  + 1
orderId  2 9
)  9 :
{!! 	
var"" 

getBilling"" 
="" 
_billing"" %
.""% &
Find""& *
<""* +
Billing""+ 2
>""2 3
(""3 4
billing""4 ;
=>""< >
billing""? F
.""F G
Order""G L
.""L M
OrderId""M T
==""U W
orderId""X _
)""_ `
.""` a
FirstOrDefault""a o
(""o p
)""p q
;""q r
return$$ 

getBilling$$ 
;$$ 
}%% 	
public'' 
Billing'' 
GetBillingByBillId'' )
('') *
string''* 0
billId''1 7
)''7 8
{(( 	
var)) 

getBilling)) 
=)) 
_billing)) %
.))% &
Find))& *
<))* +
Billing))+ 2
>))2 3
())3 4
billing))4 ;
=>))< >
billing))? F
.))F G
BillId))G M
==))N P
billId))Q W
)))W X
.))X Y
FirstOrDefault))Y g
())g h
)))h i
;))i j
return++ 

getBilling++ 
;++ 
},, 	
public.. 
void.. $
UpdateBillingOrderStatus.. ,
(.., -
string..- 3
orderId..4 ;
,..; <
Order..= B
orderIn..C J
)..J K
{// 	
var00 
filter00 
=00 
Builders00 !
<00! "
Billing00" )
>00) *
.00* +
Filter00+ 1
.001 2
Eq002 4
(004 5
billing005 <
=>00= ?
billing00@ G
.00G H
Order00H M
.00M N
OrderId00N U
,00U V
orderId00W ^
)00^ _
;00_ `
var11 
update11 
=11 
Builders11 !
<11! "
Billing11" )
>11) *
.11* +
Update11+ 1
.111 2
Set112 5
(115 6
billing116 =
=>11> @
billing11A H
.11H I

BillStatus11I S
,11S T
orderIn11U \
.11\ ]
OrderStatus11] h
)11h i
;11i j
_billing33 
.33 
	UpdateOne33 
(33 
filter33 %
,33% &
update33' -
)33- .
;33. /
}44 	
public66 
void66 $
UpdateBillingAssignOrder66 ,
(66, -
string66- 3
orderId664 ;
,66; <
string66= C
teamId66D J
,66J K
OrderTracking66L Y
orderTracking66Z g
)66g h
{77 	
var88 
filter88 
=88 
Builders88 !
<88! "
Billing88" )
>88) *
.88* +
Filter88+ 1
.881 2
Eq882 4
(884 5
billing885 <
=>88= ?
billing88@ G
.88G H
Order88H M
.88M N
OrderId88N U
,88U V
orderId88W ^
)88^ _
;88_ `
var;; 
update;; 
=;; 
Builders;; !
<;;! "
Billing;;" )
>;;) *
.;;* +
Update;;+ 1
.;;1 2
Set;;2 5
(;;5 6
billing;;6 =
=>;;> @
billing;;A H
.;;H I
Order;;I N
.;;N O
TeamId;;O U
,;;U V
teamId;;W ]
);;] ^
;;;^ _
_billing== 
.== 
	UpdateOne== 
(== 
filter== %
,==% &
update==' -
)==- .
;==. /
update@@ 
=@@ 
Builders@@ 
<@@ 
Billing@@ %
>@@% &
.@@& '
Update@@' -
.@@- .
Push@@. 2
(@@2 3
billing@@3 :
=>@@; =
billing@@> E
.@@E F
Order@@F K
.@@K L
OrderTracking@@L Y
,@@Y Z
orderTracking@@[ h
)@@h i
;@@i j
_billingBB 
.BB 
	UpdateOneBB 
(BB 
filterBB %
,BB% &
updateBB' -
)BB- .
;BB. /
}CC 	
publicEE 
voidEE &
UpdateBillingCompleteOrderEE .
(EE. /
stringEE/ 5
orderIdEE6 =
,EE= >
OrderEE? D
orderInEEE L
)EEL M
{FF 	
varGG 
existingBillingGG 
=GG  !
_billingGG" *
.GG* +
FindGG+ /
<GG/ 0
BillingGG0 7
>GG7 8
(GG8 9
billingGG9 @
=>GGA C
billingGGD K
.GGK L
OrderGGL Q
.GGQ R
OrderIdGGR Y
==GGZ \
orderIdGG] d
)GGd e
.GGe f
FirstOrDefaultGGf t
(GGt u
)GGu v
;GGv w
ifJJ 
(JJ 
existingBillingJJ 
.JJ  
OrderJJ  %
.JJ% &

OrderImageJJ& 0
!=JJ1 3
orderInJJ4 ;
.JJ; <

OrderImageJJ< F
)JJF G
{KK 
varLL 
filterLL 
=LL 
BuildersLL %
<LL% &
BillingLL& -
>LL- .
.LL. /
FilterLL/ 5
.LL5 6
EqLL6 8
(LL8 9
billingLL9 @
=>LLA C
billingLLD K
.LLK L
OrderLLL Q
.LLQ R
OrderIdLLR Y
,LLY Z
orderIdLL[ b
)LLb c
;LLc d
varMM 
updateMM 
=MM 
BuildersMM %
<MM% &
BillingMM& -
>MM- .
.MM. /
UpdateMM/ 5
.MM5 6
SetMM6 9
(MM9 :
billingMM: A
=>MMB D
billingMME L
.MML M
OrderMMM R
.MMR S

OrderImageMMS ]
,MM] ^
orderInMM_ f
.MMf g

OrderImageMMg q
)MMq r
;MMr s
_billingOO 
.OO 
	UpdateOneOO "
(OO" #
filterOO# )
,OO) *
updateOO+ 1
)OO1 2
;OO2 3
}PP 
ifSS 
(SS 
existingBillingSS 
.SS  
OrderSS  %
.SS% &
OrderCoordsSS& 1
!=SS2 4
orderInSS5 <
.SS< =
OrderCoordsSS= H
)SSH I
{TT 
varUU 
filterUU 
=UU 
BuildersUU %
<UU% &
BillingUU& -
>UU- .
.UU. /
FilterUU/ 5
.UU5 6
EqUU6 8
(UU8 9
billingUU9 @
=>UUA C
billingUUD K
.UUK L
OrderUUL Q
.UUQ R
OrderIdUUR Y
,UUY Z
orderIdUU[ b
)UUb c
;UUc d
varVV 
updateVV 
=VV 
BuildersVV %
<VV% &
BillingVV& -
>VV- .
.VV. /
UpdateVV/ 5
.VV5 6
SetVV6 9
(VV9 :
billingVV: A
=>VVB D
billingVVE L
.VVL M
OrderVVM R
.VVR S
OrderCoordsVVS ^
,VV^ _
orderInVV` g
.VVg h
OrderCoordsVVh s
)VVs t
;VVt u
_billingXX 
.XX 
	UpdateOneXX "
(XX" #
filterXX# )
,XX) *
updateXX+ 1
)XX1 2
;XX2 3
}YY 
var\\ 
filter2\\ 
=\\ 
Builders\\ "
<\\" #
Billing\\# *
>\\* +
.\\+ ,
Filter\\, 2
.\\2 3
Eq\\3 5
(\\5 6
billing\\6 =
=>\\> @
billing\\A H
.\\H I
Order\\I N
.\\N O
OrderId\\O V
,\\V W
orderId\\X _
)\\_ `
;\\` a
var]] 
update2]] 
=]] 
Builders]] "
<]]" #
Billing]]# *
>]]* +
.]]+ ,
Update]], 2
.]]2 3
Push]]3 7
(]]7 8
billing]]8 ?
=>]]@ B
billing]]C J
.]]J K
Order]]K P
.]]P Q
OrderTracking]]Q ^
,]]^ _
orderIn]]` g
.]]g h
OrderTracking]]h u
[]]u v
$num]]v w
]]]w x
)]]x y
;]]y z
_billing__ 
.__ 
	UpdateOne__ 
(__ 
filter2__ &
,__& '
update2__( /
)__/ 0
;__0 1
}`` 	
publicbb 
voidbb $
DeleteBillingByBillingIdbb ,
(bb, -
stringbb- 3
	billingIdbb4 =
)bb= >
{cc 	
_billingdd 
.dd 
	DeleteOnedd 
(dd 
billingdd &
=>dd' )
billingdd* 1
.dd1 2
BillIddd2 8
==dd9 ;
	billingIddd< E
)ddE F
;ddF G
}ee 	
publicgg 
voidgg "
DeleteBillingByOrderIdgg *
(gg* +
stringgg+ 1
orderIdgg2 9
)gg9 :
{hh 	
varii 
filterii 
=ii 
Buildersii !
<ii! "
Billingii" )
>ii) *
.ii* +
Filterii+ 1
.ii1 2
Eqii2 4
(ii4 5
billingii5 <
=>ii= ?
billingii@ G
.iiG H
OrderiiH M
.iiM N
OrderIdiiN U
,iiU V
orderIdiiW ^
)ii^ _
;ii_ `
_billingjj 
.jj 

DeleteManyjj 
(jj  
filterjj  &
)jj& '
;jj' (
}kk 	
}ll 
}mm ∂
XC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\AzureBlob\IBlobService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
.  
	AzureBlob  )
{ 
public 

	interface 
IBlobService !
{ 
Task 
< 
string 
> 
UploadFileAsync $
($ %
Stream% +

fileStream, 6
,6 7
string8 >
fileName? G
)G H
;H I
Task 
< 
byte 
[ 
] 
> 
DownloadFileAsync &
(& '
string' -
fileName. 6
)6 7
;7 8
} 
} ¸
WC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\AzureBlob\BlobService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
.  
	AzureBlob  )
{ 
public 

class 
BlobService 
: 
IBlobService +
{ 
private 
readonly 
BlobServiceClient *
_blobServiceClient+ =
;= >
private 
readonly 
string 
_containerName  .
;. /
public

 
BlobService

 
(

 
string

 !
connectionString

" 2
,

2 3
string

4 :
containerName

; H
)

H I
{ 	
_blobServiceClient 
=  
new! $
BlobServiceClient% 6
(6 7
connectionString7 G
)G H
;H I
_containerName 
= 
containerName *
;* +
} 	
public 
async 
Task 
< 
string  
>  !
UploadFileAsync" 1
(1 2
Stream2 8

fileStream9 C
,C D
stringE K
fileNameL T
)T U
{ 	
var 
containerClient 
=  !
_blobServiceClient" 4
.4 5"
GetBlobContainerClient5 K
(K L
_containerNameL Z
)Z [
;[ \
var 

blobClient 
= 
containerClient ,
., -
GetBlobClient- :
(: ;
fileName; C
)C D
;D E
await 

blobClient 
. 
UploadAsync (
(( )

fileStream) 3
,3 4
true5 9
)9 :
;: ;
return 

blobClient 
. 
Uri !
.! "
ToString" *
(* +
)+ ,
;, -
} 	
public 
async 
Task 
< 
byte 
[ 
]  
>  !
DownloadFileAsync" 3
(3 4
string4 :
fileName; C
)C D
{ 	
var 
containerClient 
=  !
_blobServiceClient" 4
.4 5"
GetBlobContainerClient5 K
(K L
_containerNameL Z
)Z [
;[ \
var 

blobClient 
= 
containerClient ,
., -
GetBlobClient- :
(: ;
fileName; C
)C D
;D E
var 
downloadInfo 
= 
await $

blobClient% /
./ 0
DownloadAsync0 =
(= >
)> ?
;? @
using 
( 
var 
memoryStream #
=$ %
new& )
MemoryStream* 6
(6 7
)7 8
)8 9
{ 
await 
downloadInfo "
." #
Value# (
.( )
Content) 0
.0 1
CopyToAsync1 <
(< =
memoryStream= I
)I J
;J K
return   
memoryStream   #
.  # $
ToArray  $ +
(  + ,
)  , -
;  - .
}!! 
}"" 	
}## 
}$$ ©R
MC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Service\AuthService.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Service 
{ 
public 

class 
AuthService 
: 
IAuthService +
{ 
private		 
readonly		 
IMongoCollection		 )
<		) *
Auth		* .
>		. /
_auths		0 6
;		6 7
public 
AuthService 
( #
IAuthCollectionSettings 2
settings3 ;
,; <"
IMongoDatabaseSettings= S
dbT V
,V W
IMongoClientX d
mongoCliente p
)p q
{ 	
var 
database 
= 
mongoClient &
.& '
GetDatabase' 2
(2 3
db3 5
.5 6
DatabaseName6 B
)B C
;C D
_auths 
= 
database 
. 
GetCollection +
<+ ,
Auth, 0
>0 1
(1 2
settings2 :
.: ;
AuthCollectionName; M
)M N
;N O
} 	
public 
Auth 
Create 
( 
Auth 
auth  $
)$ %
{ 	
_auths 
. 
	InsertOne 
( 
auth !
)! "
;" #
return 
auth 
; 
} 	
public 
List 
< 
Auth 
> 
Get 
( 
) 
{ 	
var 
	listAuths 
= 
_auths "
." #
Find# '
(' (
auth( ,
=>- /
true0 4
)4 5
.5 6
ToList6 <
(< =
)= >
;> ?
return 
	listAuths 
; 
} 	
public 
Auth 
Get 
( 
string 
id !
)! "
{ 	
var   
getAuth   
=   
_auths    
.    !
Find  ! %
<  % &
Auth  & *
>  * +
(  + ,
auth  , 0
=>  1 3
auth  4 8
.  8 9
UserId  9 ?
==  @ B
id  C E
)  E F
.  F G
FirstOrDefault  G U
(  U V
)  V W
;  W X
return"" 
getAuth"" 
;"" 
}## 	
public%% 
Auth%% 

GetByEmail%% 
(%% 
string%% %
email%%& +
)%%+ ,
{&& 	
var'' 
getAuth'' 
='' 
_auths''  
.''  !
Find''! %
<''% &
Auth''& *
>''* +
(''+ ,
auth'', 0
=>''1 3
auth''4 8
.''8 9
Email''9 >
==''? A
email''B G
)''G H
.''H I
FirstOrDefault''I W
(''W X
)''X Y
;''Y Z
return)) 
getAuth)) 
;)) 
}** 	
public,, 
void,, 
Remove,, 
(,, 
string,, !
id,," $
),,$ %
{-- 	
_auths.. 
... 
	DeleteOne.. 
(.. 
auth.. !
=>.." $
auth..% )
...) *
UserId..* 0
==..1 3
id..4 6
)..6 7
;..7 8
}// 	
public11 
void11 
Update11 
(11 
string11 !
id11" $
,11$ %
Auth11& *
authIn11+ 1
)111 2
{22 	
var33 
existingAuth33 
=33 
_auths33 %
.33% &
Find33& *
<33* +
Auth33+ /
>33/ 0
(330 1
auth331 5
=>336 8
auth339 =
.33= >
UserId33> D
==33E G
id33H J
)33J K
.33K L
FirstOrDefault33L Z
(33Z [
)33[ \
;33\ ]
if55 
(55 
existingAuth55 
==55 
null55  $
)55$ %
{66 
_auths77 
.77 
	InsertOne77  
(77  !
authIn77! '
)77' (
;77( )
}88 
if;; 
(;; 
!;; 
string;; 
.;; 
IsNullOrEmpty;; %
(;;% &
authIn;;& ,
.;;, -
Role;;- 1
);;1 2
&&;;3 5
(;;6 7
existingAuth;;7 C
!;;C D
.;;D E
Role;;E I
!=;;J L
authIn;;M S
.;;S T
Role;;T X
);;X Y
);;Y Z
{<< 
var== 
filter== 
=== 
Builders== %
<==% &
Auth==& *
>==* +
.==+ ,
Filter==, 2
.==2 3
Eq==3 5
(==5 6
$str==6 ;
,==; <
id=== ?
)==? @
;==@ A
var>> 
update>> 
=>> 
Builders>> %
<>>% &
Auth>>& *
>>>* +
.>>+ ,
Update>>, 2
.>>2 3
Set>>3 6
(>>6 7
$str>>7 =
,>>= >
authIn>>? E
.>>E F
Role>>F J
)>>J K
;>>K L
_auths@@ 
.@@ 
	UpdateOne@@  
(@@  !
filter@@! '
,@@' (
update@@) /
)@@/ 0
;@@0 1
}AA 
ifDD 
(DD 
!DD 
stringDD 
.DD 
IsNullOrEmptyDD %
(DD% &
authInDD& ,
.DD, -
FullnameDD- 5
)DD5 6
&&DD7 9
(DD: ;
existingAuthDD; G
!DDG H
.DDH I
FullnameDDI Q
!=DDR T
authInDDU [
.DD[ \
FullnameDD\ d
)DDd e
)DDe f
{EE 
varFF 
filterFF 
=FF 
BuildersFF %
<FF% &
AuthFF& *
>FF* +
.FF+ ,
FilterFF, 2
.FF2 3
EqFF3 5
(FF5 6
$strFF6 ;
,FF; <
idFF= ?
)FF? @
;FF@ A
varGG 
updateGG 
=GG 
BuildersGG %
<GG% &
AuthGG& *
>GG* +
.GG+ ,
UpdateGG, 2
.GG2 3
SetGG3 6
(GG6 7
$strGG7 A
,GGA B
authInGGC I
.GGI J
FullnameGGJ R
)GGR S
;GGS T
_authsII 
.II 
	UpdateOneII  
(II  !
filterII! '
,II' (
updateII) /
)II/ 0
;II0 1
}JJ 
ifMM 
(MM 
!MM 
stringMM 
.MM 
IsNullOrEmptyMM %
(MM% &
authInMM& ,
.MM, -
EmailMM- 2
)MM2 3
&&MM4 6
(MM7 8
existingAuthMM8 D
!MMD E
.MME F
EmailMMF K
!=MML N
authInMMO U
.MMU V
EmailMMV [
)MM[ \
)MM\ ]
{NN 
varOO 
filterOO 
=OO 
BuildersOO %
<OO% &
AuthOO& *
>OO* +
.OO+ ,
FilterOO, 2
.OO2 3
EqOO3 5
(OO5 6
$strOO6 ;
,OO; <
idOO= ?
)OO? @
;OO@ A
varPP 
updatePP 
=PP 
BuildersPP %
<PP% &
AuthPP& *
>PP* +
.PP+ ,
UpdatePP, 2
.PP2 3
SetPP3 6
(PP6 7
$strPP7 >
,PP> ?
authInPP@ F
.PPF G
EmailPPG L
)PPL M
;PPM N
_authsRR 
.RR 
	UpdateOneRR  
(RR  !
filterRR! '
,RR' (
updateRR) /
)RR/ 0
;RR0 1
}SS 
ifVV 
(VV 
!VV 
stringVV 
.VV 
IsNullOrEmptyVV %
(VV% &
authInVV& ,
.VV, -

ContactNumVV- 7
)VV7 8
&&VV9 ;
(VV< =
existingAuthVV= I
!VVI J
.VVJ K

ContactNumVVK U
!=VVV X
authInVVY _
.VV_ `

ContactNumVV` j
)VVj k
)VVk l
{WW 
varXX 
filterXX 
=XX 
BuildersXX %
<XX% &
AuthXX& *
>XX* +
.XX+ ,
FilterXX, 2
.XX2 3
EqXX3 5
(XX5 6
$strXX6 ;
,XX; <
idXX= ?
)XX? @
;XX@ A
varYY 
updateYY 
=YY 
BuildersYY %
<YY% &
AuthYY& *
>YY* +
.YY+ ,
UpdateYY, 2
.YY2 3
SetYY3 6
(YY6 7
$strYY7 C
,YYC D
authInYYE K
.YYK L

ContactNumYYL V
)YYV W
;YYW X
_auths[[ 
.[[ 
	UpdateOne[[  
([[  !
filter[[! '
,[[' (
update[[) /
)[[/ 0
;[[0 1
}\\ 
if__ 
(__ 
!__ 
string__ 
.__ 
IsNullOrEmpty__ %
(__% &
authIn__& ,
.__, -
Username__- 5
)__5 6
&&__7 9
(__: ;
existingAuth__; G
!__G H
.__H I
Username__I Q
!=__R T
authIn__U [
.__[ \
Username__\ d
)__d e
)__e f
{`` 
varaa 
filteraa 
=aa 
Buildersaa %
<aa% &
Authaa& *
>aa* +
.aa+ ,
Filteraa, 2
.aa2 3
Eqaa3 5
(aa5 6
$straa6 ;
,aa; <
idaa= ?
)aa? @
;aa@ A
varbb 
updatebb 
=bb 
Buildersbb %
<bb% &
Authbb& *
>bb* +
.bb+ ,
Updatebb, 2
.bb2 3
Setbb3 6
(bb6 7
$strbb7 A
,bbA B
authInbbC I
.bbI J
UsernamebbJ R
)bbR S
;bbS T
_authsdd 
.dd 
	UpdateOnedd  
(dd  !
filterdd! '
,dd' (
updatedd) /
)dd/ 0
;dd0 1
}ee 
}pp 	
}qq 
}rr Û≠
AC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Program.cs
var 
builder 
= 
WebApplication 
. 
CreateBuilder *
(* +
args+ /
)/ 0
;0 1
builder 
. 
Services 
. 
	Configure 
< (
StudentStoreDatabaseSettings 7
>7 8
(8 9
builder9 @
.@ A
ConfigurationA N
.N O

GetSectionO Y
(Y Z
nameofZ `
(` a(
StudentStoreDatabaseSettingsa }
)} ~
)~ 
)	 Ä
;
Ä Å
builder 
. 
Services 
. 
AddSingleton 
< )
IStudentStoreDatabaseSettings ;
>; <
(< =
sp= ?
=>@ B
spC E
.E F
GetRequiredServiceF X
<X Y
IOptionsY a
<a b(
StudentStoreDatabaseSettingsb ~
>~ 
>	 Ä
(
Ä Å
)
Å Ç
.
Ç É
Value
É à
)
à â
;
â ä
builder 
. 
Services 
. 
AddSingleton 
< 
IMongoClient *
>* +
(+ ,
s, -
=>. 0
new1 4
MongoClient5 @
(@ A
builderA H
.H I
ConfigurationI V
.V W
GetValueW _
<_ `
string` f
>f g
(g h
$str	h ó
)
ó ò
)
ò ô
)
ô ö
;
ö õ
builder 
. 
Services 
. 
	AddScoped 
< 
IStudentService *
,* +
StudentService, :
>: ;
(; <
)< =
;= >
builder 
. 
Services 
. 
	Configure 
< !
MongoDatabaseSettings 0
>0 1
(1 2
builder2 9
.9 :
Configuration: G
.G H

GetSectionH R
(R S
$strS j
)j k
)k l
;l m
builder 
. 
Services 
. 
AddSingleton 
< "
IMongoDatabaseSettings 4
>4 5
(5 6
sp6 8
=>9 ;
sp< >
.> ?
GetRequiredService? Q
<Q R
IOptionsR Z
<Z [!
MongoDatabaseSettings[ p
>p q
>q r
(r s
)s t
.t u
Valueu z
)z {
;{ |
builder 
. 
Services 
. 
AddSingleton 
< 
IMongoClient *
>* +
(+ ,
s, -
=>. 0
new1 4
MongoClient5 @
(@ A
builderA H
.H I
ConfigurationI V
.V W
GetValueW _
<_ `
string` f
>f g
(g h
$str	h ê
)
ê ë
)
ë í
)
í ì
;
ì î
builder 
. 
Services 
. 
	Configure 
< "
AuthCollectionSettings 1
>1 2
(2 3
builder3 :
.: ;
Configuration; H
.H I

GetSectionI S
(S T
nameofT Z
(Z ["
AuthCollectionSettings[ q
)q r
)r s
)s t
;t u
builder 
. 
Services 
. 
AddSingleton 
< #
IAuthCollectionSettings 5
>5 6
(6 7
sp7 9
=>: <
sp= ?
.? @
GetRequiredService@ R
<R S
IOptionsS [
<[ \"
AuthCollectionSettings\ r
>r s
>s t
(t u
)u v
.v w
Valuew |
)| }
;} ~
builder 
. 
Services 
. 
	AddScoped 
< 
IAuthService '
,' (
AuthService) 4
>4 5
(5 6
)6 7
;7 8
builder 
. 
Services 
. 
	Configure 
< *
OrganizationCollectionSettings 9
>9 :
(: ;
builder; B
.B C
ConfigurationC P
.P Q

GetSectionQ [
([ \
nameof\ b
(b c+
OrganizationCollectionSettings	c Å
)
Å Ç
)
Ç É
)
É Ñ
;
Ñ Ö
builder 
. 
Services 
. 
AddSingleton 
< +
IOrganizationCollectionSettings =
>= >
(> ?
sp? A
=>B D
spE G
.G H
GetRequiredServiceH Z
<Z [
IOptions[ c
<c d+
OrganizationCollectionSettings	d Ç
>
Ç É
>
É Ñ
(
Ñ Ö
)
Ö Ü
.
Ü á
Value
á å
)
å ç
;
ç é
builder 
. 
Services 
. 
	AddScoped 
<  
IOrganizationService /
,/ 0
OrganizationService1 D
>D E
(E F
)F G
;G H
builder!! 
.!! 
Services!! 
.!! 
	Configure!! 
<!! ,
 PlantingMemberCollectionSettings!! ;
>!!; <
(!!< =
builder!!= D
.!!D E
Configuration!!E R
.!!R S

GetSection!!S ]
(!!] ^
nameof!!^ d
(!!d e-
 PlantingMemberCollectionSettings	!!e Ö
)
!!Ö Ü
)
!!Ü á
)
!!á à
;
!!à â
builder"" 
."" 
Services"" 
."" 
AddSingleton"" 
<"" -
!IPlantingMemberCollectionSettings"" ?
>""? @
(""@ A
sp""A C
=>""D F
sp""G I
.""I J
GetRequiredService""J \
<""\ ]
IOptions""] e
<""e f-
 PlantingMemberCollectionSettings	""f Ü
>
""Ü á
>
""á à
(
""à â
)
""â ä
.
""ä ã
Value
""ã ê
)
""ê ë
;
""ë í
builder## 
.## 
Services## 
.## 
	AddScoped## 
<## "
IPlantingMemberService## 1
,##1 2!
PlantingMemberService##3 H
>##H I
(##I J
)##J K
;##K L
builder%% 
.%% 
Services%% 
.%% 
	Configure%% 
<%% *
PlantingTeamCollectionSettings%% 9
>%%9 :
(%%: ;
builder%%; B
.%%B C
Configuration%%C P
.%%P Q

GetSection%%Q [
(%%[ \
nameof%%\ b
(%%b c+
PlantingTeamCollectionSettings	%%c Å
)
%%Å Ç
)
%%Ç É
)
%%É Ñ
;
%%Ñ Ö
builder&& 
.&& 
Services&& 
.&& 
AddSingleton&& 
<&& +
IPlantingTeamCollectionSettings&& =
>&&= >
(&&> ?
sp&&? A
=>&&B D
sp&&E G
.&&G H
GetRequiredService&&H Z
<&&Z [
IOptions&&[ c
<&&c d+
PlantingTeamCollectionSettings	&&d Ç
>
&&Ç É
>
&&É Ñ
(
&&Ñ Ö
)
&&Ö Ü
.
&&Ü á
Value
&&á å
)
&&å ç
;
&&ç é
builder'' 
.'' 
Services'' 
.'' 
	AddScoped'' 
<''  
IPlantingTeamService'' /
,''/ 0
PlantingTeamService''1 D
>''D E
(''E F
)''F G
;''G H
builder)) 
.)) 
Services)) 
.)) 
	Configure)) 
<)) %
PackageCollectionSettings)) 4
>))4 5
())5 6
builder))6 =
.))= >
Configuration))> K
.))K L

GetSection))L V
())V W
nameof))W ]
())] ^%
PackageCollectionSettings))^ w
)))w x
)))x y
)))y z
;))z {
builder** 
.** 
Services** 
.** 
AddSingleton** 
<** &
IPackageCollectionSettings** 8
>**8 9
(**9 :
sp**: <
=>**= ?
sp**@ B
.**B C
GetRequiredService**C U
<**U V
IOptions**V ^
<**^ _%
PackageCollectionSettings**_ x
>**x y
>**y z
(**z {
)**{ |
.**| }
Value	**} Ç
)
**Ç É
;
**É Ñ
builder++ 
.++ 
Services++ 
.++ 
	AddScoped++ 
<++ 
IPackageService++ *
,++* +
PackageService++, :
>++: ;
(++; <
)++< =
;++= >
builder-- 
.-- 
Services-- 
.-- 
	Configure-- 
<-- #
OrderCollectionSettings-- 2
>--2 3
(--3 4
builder--4 ;
.--; <
Configuration--< I
.--I J

GetSection--J T
(--T U
nameof--U [
(--[ \#
OrderCollectionSettings--\ s
)--s t
)--t u
)--u v
;--v w
builder.. 
... 
Services.. 
... 
AddSingleton.. 
<.. $
IOrderCollectionSettings.. 6
>..6 7
(..7 8
sp..8 :
=>..; =
sp..> @
...@ A
GetRequiredService..A S
<..S T
IOptions..T \
<..\ ]#
OrderCollectionSettings..] t
>..t u
>..u v
(..v w
)..w x
...x y
Value..y ~
)..~ 
;	.. Ä
builder// 
.// 
Services// 
.// 
	AddScoped// 
<// 
IOrderService// (
,//( )
OrderService//* 6
>//6 7
(//7 8
)//8 9
;//9 :
builder11 
.11 
Services11 
.11 
	Configure11 
<11 &
CustomerCollectionSettings11 5
>115 6
(116 7
builder117 >
.11> ?
Configuration11? L
.11L M

GetSection11M W
(11W X
nameof11X ^
(11^ _&
CustomerCollectionSettings11_ y
)11y z
)11z {
)11{ |
;11| }
builder22 
.22 
Services22 
.22 
AddSingleton22 
<22 '
ICustomerCollectionSettings22 9
>229 :
(22: ;
sp22; =
=>22> @
sp22A C
.22C D
GetRequiredService22D V
<22V W
IOptions22W _
<22_ `&
CustomerCollectionSettings22` z
>22z {
>22{ |
(22| }
)22} ~
.22~ 
Value	22 Ñ
)
22Ñ Ö
;
22Ö Ü
builder33 
.33 
Services33 
.33 
	AddScoped33 
<33 
ICustomerService33 +
,33+ ,
Kinoro33- 3
.333 4
Server334 :
.33: ;
Service33; B
.33B C
CustomerService33C R
>33R S
(33S T
)33T U
;33U V
builder55 
.55 
Services55 
.55 
	Configure55 
<55 %
BillingCollectionSettings55 4
>554 5
(555 6
builder556 =
.55= >
Configuration55> K
.55K L

GetSection55L V
(55V W
nameof55W ]
(55] ^%
BillingCollectionSettings55^ w
)55w x
)55x y
)55y z
;55z {
builder66 
.66 
Services66 
.66 
AddSingleton66 
<66 &
IBillingCollectionSettings66 8
>668 9
(669 :
sp66: <
=>66= ?
sp66@ B
.66B C
GetRequiredService66C U
<66U V
IOptions66V ^
<66^ _%
BillingCollectionSettings66_ x
>66x y
>66y z
(66z {
)66{ |
.66| }
Value	66} Ç
)
66Ç É
;
66É Ñ
builder77 
.77 
Services77 
.77 
	AddScoped77 
<77 
IBillingService77 *
,77* +
BillingService77, :
>77: ;
(77; <
)77< =
;77= >
builder99 
.99 
Services99 
.99 
	Configure99 
<99 (
CoordinateCollectionSettings99 7
>997 8
(998 9
builder999 @
.99@ A
Configuration99A N
.99N O

GetSection99O Y
(99Y Z
nameof99Z `
(99` a(
CoordinateCollectionSettings99a }
)99} ~
)99~ 
)	99 Ä
;
99Ä Å
builder:: 
.:: 
Services:: 
.:: 
AddSingleton:: 
<:: )
ICoordinateCollectionSettings:: ;
>::; <
(::< =
sp::= ?
=>::@ B
sp::C E
.::E F
GetRequiredService::F X
<::X Y
IOptions::Y a
<::a b(
CoordinateCollectionSettings::b ~
>::~ 
>	:: Ä
(
::Ä Å
)
::Å Ç
.
::Ç É
Value
::É à
)
::à â
;
::â ä
builder;; 
.;; 
Services;; 
.;; 
	AddScoped;; 
<;; 
ICoordinateService;; -
,;;- .
CoordinateService;;/ @
>;;@ A
(;;A B
);;B C
;;;C D
builder== 
.== 
Services== 
.== 
	Configure== 
<== *
CertificatesCollectionSettings== 9
>==9 :
(==: ;
builder==; B
.==B C
Configuration==C P
.==P Q

GetSection==Q [
(==[ \
nameof==\ b
(==b c+
CertificatesCollectionSettings	==c Å
)
==Å Ç
)
==Ç É
)
==É Ñ
;
==Ñ Ö
builder>> 
.>> 
Services>> 
.>> 
AddSingleton>> 
<>> +
ICertificatesCollectionSettings>> =
>>>= >
(>>> ?
sp>>? A
=>>>B D
sp>>E G
.>>G H
GetRequiredService>>H Z
<>>Z [
IOptions>>[ c
<>>c d+
CertificatesCollectionSettings	>>d Ç
>
>>Ç É
>
>>É Ñ
(
>>Ñ Ö
)
>>Ö Ü
.
>>Ü á
Value
>>á å
)
>>å ç
;
>>ç é
builder?? 
.?? 
Services?? 
.?? 
	AddScoped?? 
<?? 
ICertificateService?? .
,??. /
CertificateService??0 B
>??B C
(??C D
)??D E
;??E F
builderAA 
.AA 
ServicesAA 
.AA 
	ConfigureAA 
<AA $
RefundCollectionSettingsAA 3
>AA3 4
(AA4 5
builderAA5 <
.AA< =
ConfigurationAA= J
.AAJ K

GetSectionAAK U
(AAU V
nameofAAV \
(AA\ ]$
RefundCollectionSettingsAA] u
)AAu v
)AAv w
)AAw x
;AAx y
builderBB 
.BB 
ServicesBB 
.BB 
AddSingletonBB 
<BB %
IRefundCollectionSettingsBB 7
>BB7 8
(BB8 9
spBB9 ;
=>BB< >
spBB? A
.BBA B
GetRequiredServiceBBB T
<BBT U
IOptionsBBU ]
<BB] ^$
RefundCollectionSettingsBB^ v
>BBv w
>BBw x
(BBx y
)BBy z
.BBz {
Value	BB{ Ä
)
BBÄ Å
;
BBÅ Ç
builderCC 
.CC 
ServicesCC 
.CC 
	AddScopedCC 
<CC 
IRefundServiceCC )
,CC) *
KinoroCC+ 1
.CC1 2
ServerCC2 8
.CC8 9
ServiceCC9 @
.CC@ A
RefundServiceCCA N
>CCN O
(CCO P
)CCP Q
;CCQ R
builderFF 
.FF 
ServicesFF 
.FF 
AddSingletonFF 
<FF 
IBlobServiceFF *
,FF* +
BlobServiceFF, 7
>FF7 8
(FF8 9
spFF9 ;
=>FF< >
{GG 
varHH 
configurationHH 
=HH 
spHH 
.HH 
GetRequiredServiceHH -
<HH- .
IConfigurationHH. <
>HH< =
(HH= >
)HH> ?
;HH? @
varII 
connectionStringII 
=II 
configurationII (
.II( )
GetValueII) 1
<II1 2
stringII2 8
>II8 9
(II9 :
$strII: Y
)IIY Z
;IIZ [
varJJ 
containerNameJJ 
=JJ 
configurationJJ %
.JJ% &
GetValueJJ& .
<JJ. /
stringJJ/ 5
>JJ5 6
(JJ6 7
$strJJ7 S
)JJS T
;JJT U
returnKK 

newKK 
BlobServiceKK 
(KK 
connectionStringKK +
,KK+ ,
containerNameKK- :
)KK: ;
;KK; <
}LL 
)LL 
;LL 
builderNN 
.NN 
ServicesNN 
.NN 
	AddScopedNN 
<NN 
IEmailServiceNN (
,NN( )
EmailServiceNN* 6
>NN6 7
(NN7 8
)NN8 9
;NN9 :
builderQQ 
.QQ 
ServicesQQ 
.QQ 
	AddScopedQQ 
<QQ 
IGeminiAIServiceQQ +
,QQ+ ,
GeminiAIServiceQQ- <
>QQ< =
(QQ= >
)QQ> ?
;QQ? @
builderRR 
.RR 
ServicesRR 
.RR 
AddGeminiClientRR  
(RR  !
	configureRR! *
=>RR+ -
{SS 
	configureTT 
.TT 
ApiKeyTT 
=TT 
builderTT 
.TT 
ConfigurationTT ,
[TT, -
$strTT- >
]TT> ?
;TT? @
	configureUU 
.UU $
DefaultCompletionOptionsUU &
=UU' (
newUU) ,!
ChatCompletionOptionsUU- B
(UUB C
)UUC D
{VV 
ModelWW 
=WW  
ChatCompletionModelsWW $
.WW$ %
GeminiWW% +
.WW+ ,
Gemini15ProWW, 7
,WW7 8
}XX 
;XX 
}YY 
)YY 
;YY 
StripeConfiguration\\ 
.\\ 
ApiKey\\ 
=\\ 
builder\\ $
.\\$ %
Configuration\\% 2
.\\2 3

GetSection\\3 =
(\\= >
$str\\> P
)\\P Q
.\\Q R
Get\\R U
<\\U V
string\\V \
>\\\ ]
(\\] ^
)\\^ _
;\\_ `
builder__ 
.__ 
Services__ 
.__ 
AddCors__ 
(__ 
options__  
=>__! #
{`` 
optionsaa 
.aa 
	AddPolicyaa 
(aa 
$straa +
,aa+ ,
builderbb 
=>bb 
{cc 
builderdd 
.dd 
WithOriginsdd 
(dd  
$strdd  7
)dd7 8
.ee 
AllowAnyMethodee 
(ee  
)ee  !
.ff 
AllowAnyHeaderff 
(ff  
)ff  !
.gg 
AllowCredentialsgg !
(gg! "
)gg" #
;gg# $
}hh 	
)hh	 

;hh
 
}ii 
)ii 
;ii 
builderkk 
.kk 
Serviceskk 
.kk 
AddControllerskk 
(kk  
)kk  !
;kk! "
buildermm 
.mm 
Servicesmm 
.mm #
AddEndpointsApiExplorermm (
(mm( )
)mm) *
;mm* +
buildernn 
.nn 
Servicesnn 
.nn 
AddSwaggerGennn 
(nn 
)nn  
;nn  !
varpp 
apppp 
=pp 	
builderpp
 
.pp 
Buildpp 
(pp 
)pp 
;pp 
apprr 
.rr 
UseDefaultFilesrr 
(rr 
)rr 
;rr 
appss 
.ss 
UseStaticFilesss 
(ss 
)ss 
;ss 
ifvv 
(vv 
appvv 
.vv 
Environmentvv 
.vv 
IsDevelopmentvv !
(vv! "
)vv" #
)vv# $
{ww 
appxx 
.xx 

UseSwaggerxx 
(xx 
)xx 
;xx 
appyy 
.yy 
UseSwaggerUIyy 
(yy 
)yy 
;yy 
}zz 
app|| 
.|| 
UseHttpsRedirection|| 
(|| 
)|| 
;|| 
app~~ 
.~~ 
UseCors~~ 
(~~ 
app~~ 
=>~~ 
app~~ 
. 
AllowAnyOrigin 
( 
) 
.
ÄÄ 
AllowAnyMethod
ÄÄ 
(
ÄÄ 
)
ÄÄ 
.
ÅÅ
 
AllowAnyHeader
ÅÅ 
(
ÅÅ 
)
ÅÅ 
)
ÅÅ 
;
ÅÅ 
appÉÉ 
.
ÉÉ 
UseAuthorization
ÉÉ 
(
ÉÉ 
)
ÉÉ 
;
ÉÉ 
appÖÖ 
.
ÖÖ 
MapControllers
ÖÖ 
(
ÖÖ 
)
ÖÖ 
;
ÖÖ 
appáá 
.
áá 
MapFallbackToFile
áá 
(
áá 
$str
áá #
)
áá# $
;
áá$ %
appââ 
.
ââ 
Run
ââ 
(
ââ 
)
ââ 	
;
ââ	 
¶
GC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\Student.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
Student 
{ 
[		 	
BsonId			 
]		 
[

 	
BsonRepresentation

	 
(

 
BsonType

 $
.

$ %
ObjectId

% -
)

- .
]

. /
public 
string 
	StudentId 
{  !
get" %
;% &
set' *
;* +
}, -
=. /
String0 6
.6 7
Empty7 <
;< =
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
string 
Name 
{ 
get  
;  !
set" %
;% &
}' (
=) *
String+ 1
.1 2
Empty2 7
;7 8
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
string 
Email 
{ 
get !
;! "
set# &
;& '
}( )
=* +
String, 2
.2 3
Empty3 8
;8 9
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
string 
Password 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
String/ 5
.5 6
Empty6 ;
;; <
} 
} ¸
ZC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\Stripe\StripeRefundRequest.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
Stripe $
{ 
public 

class 
StripeRefundRequest $
{ 
public 
string 
PaymentIntentId %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
=4 5
string6 <
.< =
Empty= B
;B C
public 
long 
Amount 
{ 
get  
;  !
set" %
;% &
}' (
} 
} ì
aC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\Stripe\StripePaymentIntendRequest.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
Stripe $
{ 
public 

class &
StripePaymentIntendRequest +
{ 
public 
long 
Amount 
{ 
get  
;  !
set" %
;% &
}' (
} 
} Ã	
TC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\Stripe\StripeInvoice.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
Stripe $
{ 
public 

class 
StripeInvoice 
{ 
public 
string 
CustName 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
public 
string 
	CustEmail 
{  !
get" %
;% &
set' *
;* +
}, -
=. /
string0 6
.6 7
Empty7 <
;< =
public 
int 
Amount 
{ 
get 
;  
set! $
;$ %
}& '
public 
string 
Description !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
string2 8
.8 9
Empty9 >
;> ?
}		 
}

 ã
FC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\Refund.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
Refund 
{		 
[

 	
BsonId

	 
]

 
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
string 
RefundId 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
Order 
Order 
{ 
get  
;  !
set" %
;% &
}' (
=) *
new+ .
Order/ 4
(4 5
)5 6
;6 7
[ 	
BsonElement	 
( 
$str #
)# $
]$ %
public 
string 
RefundStatus "
{# $
get% (
;( )
set* -
;- .
}/ 0
=1 2
string3 9
.9 :
Empty: ?
;? @
[ 	
BsonElement	 
( 
$str $
)$ %
]% &
public 
string 
RefundReasons #
{$ %
get& )
;) *
set+ .
;. /
}0 1
=2 3
string4 :
.: ;
Empty; @
;@ A
} 
} €
LC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\PlantingTeam.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
PlantingTeam 
{ 
[		 	
BsonId			 
]		 
[

 	
BsonElement

	 
(

 
$str

 
)

 
]

 
public 
string 
TeamId 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
string- 3
.3 4
Empty4 9
;9 :
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
string 
OrgId 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
string 
TeamName 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
string 
TeamDesc 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
[ 	
BsonElement	 
( 
$str %
)% &
]& '
public 
List 
< 
PlantingMember "
>" #
PlantingMember$ 2
{3 4
get5 8
;8 9
set: =
;= >
}? @
=A B
newC F
ListG K
<K L
PlantingMemberL Z
>Z [
([ \
)\ ]
;] ^
} 
} ë
NC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\PlantingMember.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
PlantingMember 
{ 
[		 	
BsonId			 
]		 
[

 	
BsonElement

	 
(

 
$str

 
)

  
]

  !
public 
string 
MemberId 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
String/ 5
.5 6
Empty6 ;
;; <
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
Auth 
User 
{ 
get 
; 
set  #
;# $
}% &
=' (
new) ,
Auth- 1
(1 2
)2 3
;3 4
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
string 
OrgId 
{ 
get !
;! "
set# &
;& '
}( )
=* +
String, 2
.2 3
Empty3 8
;8 9
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
string 
TeamId 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
string- 3
.3 4
Empty4 9
;9 :
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
string 
Status 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
String- 3
.3 4
Empty4 9
;9 :
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
bool 
isLeader 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
false- 2
;2 3
}   
}!! ï
ZC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\PackageModel\PackageDetail.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
PackageModel *
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
PackageDetail 
{ 
[ 	
BsonElement	 
( 
$str 
) 
]  
public		 
Package		 
Package		 
{		  
get		! $
;		$ %
set		& )
;		) *
}		+ ,
=		- .
new		/ 2
Package		3 :
(		: ;
)		; <
;		< =
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
int 
Quantity 
{ 
get !
;! "
set# &
;& '
}( )
} 
} ≤
TC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\PackageModel\Package.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
PackageModel *
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
Package 
{ 
[		 	
BsonId			 
]		 
[

 	
BsonElement

	 
(

 
$str

 
)

 
]

 
public 
string 
PackId 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
String- 3
.3 4
Empty4 9
;9 :
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
string 
OrgId 
{ 
get !
;! "
set# &
;& '
}( )
=* +
String, 2
.2 3
Empty3 8
;8 9
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
string 
PackName 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
String/ 5
.5 6
Empty6 ;
;; <
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
string 
PackDesc 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
String/ 5
.5 6
Empty6 ;
;; <
[ 	
BsonElement	 
( 
$str  
)  !
]! "
public 
double 
	PackPrice 
{  !
get" %
;% &
set' *
;* +
}, -
[ 	
BsonElement	 
( 
$str  
)  !
]! "
public 
int 
	NumOfTree 
{ 
get "
;" #
set$ '
;' (
}) *
} 
} ï
LC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\Organization.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
Organization 
{ 
[		 	
BsonId			 
]		 
[

 	
BsonElement

	 
(

 
$str

 
)

 
]

 
public 
string 
OrgId 
{ 
get !
;! "
set# &
;& '
}( )
=* +
String, 2
.2 3
Empty3 8
;8 9
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
Auth 
User 
{ 
get 
; 
set  #
;# $
}% &
=' (
new) ,
Auth- 1
(1 2
)2 3
;3 4
[ 	
BsonElement	 
( 
$str 
) 
]  
public 
string 
OrgName 
{ 
get  #
;# $
set% (
;( )
}* +
=, -
String. 4
.4 5
Empty5 :
;: ;
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
string 
OrgEmail 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
String/ 5
.5 6
Empty6 ;
;; <
[ 	
BsonElement	 
( 
$str "
)" #
]# $
public 
string 
OrgReferral !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
String2 8
.8 9
Empty9 >
;> ?
[ 	
BsonElement	 
( 
$str !
)! "
]" #
public 
string 

OrgContact  
{! "
get# &
;& '
set( +
;+ ,
}- .
=/ 0
String1 7
.7 8
Empty8 =
;= >
[ 	
BsonElement	 
( 
$str 
) 
]  
public 
string 
OrgDesc 
{ 
get  #
;# $
set% (
;( )
}* +
=, -
String. 4
.4 5
Empty5 :
;: ;
[ 	
BsonElement	 
( 
$str &
)& '
]' (
public   
List   
<   
string   
>   
PlantingTeamIds   +
{  , -
get  . 1
;  1 2
set  3 6
;  6 7
}  8 9
=  : ;
new  < ?
List  @ D
<  D E
string  E K
>  K L
(  L M
)  M N
;  N O
["" 	
BsonElement""	 
("" 
$str"" %
)""% &
]""& '
public## 
string## 
OrgDateCreated## $
{##% &
get##' *
;##* +
set##, /
;##/ 0
}##1 2
=##3 4
String##5 ;
.##; <
Empty##< A
;##A B
[%% 	
BsonElement%%	 
(%% 
$str%% %
)%%% &
]%%& '
public&& 
string&& 
OrgDateUpdated&& $
{&&% &
get&&' *
;&&* +
set&&, /
;&&/ 0
}&&1 2
=&&3 4
String&&5 ;
.&&; <
Empty&&< A
;&&A B
}'' 
}(( „
XC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\OrderModel\OrderTracking.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 

OrderModel (
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
OrderTracking 
{ 
[ 	
BsonElement	 
( 
$str '
)' (
]( )
public		 
string		 
TrackDescription		 &
{		' (
get		) ,
;		, -
set		. 1
;		1 2
}		3 4
=		5 6
string		7 =
.		= >
Empty		> C
;		C D
[ 	
BsonElement	 
( 
$str  
)  !
]! "
public 
string 
	TrackDate 
{  !
get" %
;% &
set' *
;* +
}, -
=. /
string0 6
.6 7
Empty7 <
;< =
} 
} Ô&
PC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\OrderModel\Order.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 

OrderModel (
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
Order 
{		 
[

 	
BsonId

	 
]

 
[ 	
BsonElement	 
( 
$str 
) 
]  
public 
string 
OrderId 
{ 
get  #
;# $
set% (
;( )
}* +
=, -
string. 4
.4 5
Empty5 :
;: ;
[ 	
BsonElement	 
( 
$str %
)% &
]& '
public 
List 
< 
PackageDetail !
>! "
PackageDetails# 1
{2 3
get4 7
;7 8
set9 <
;< =
}> ?
=@ A
newB E
ListF J
<J K
PackageDetailK X
>X Y
(Y Z
)Z [
;[ \
[ 	
BsonElement	 
( 
$str "
)" #
]# $
public 
string 
OrderStatus !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
string2 8
.8 9
Empty9 >
;> ?
[ 	
BsonElement	 
( 
$str  
)  !
]! "
public 
string 
	OrderDesc 
{  !
get" %
;% &
set' *
;* +
}, -
=. /
string0 6
.6 7
Empty7 <
;< =
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
int 
Quantity 
{ 
get !
;! "
set# &
;& '
}( )
[ 	
BsonElement	 
( 
$str !
)! "
]" #
public 
double 

TotalPrice  
{! "
get# &
;& '
set( +
;+ ,
}- .
[ 	
BsonElement	 
( 
$str  
)  !
]! "
public 
int 
	TotalTree 
{ 
get "
;" #
set$ '
;' (
}) *
[   	
BsonElement  	 
(   
$str   '
)  ' (
]  ( )
public!! 
string!! 
OrderDateCreated!! &
{!!' (
get!!) ,
;!!, -
set!!. 1
;!!1 2
}!!3 4
=!!5 6
string!!7 =
.!!= >
Empty!!> C
;!!C D
[## 	
BsonElement##	 
(## 
$str## 
)##  
]##  !
public$$ 
string$$ 

OrderImage$$  
{$$! "
get$$# &
;$$& '
set$$( +
;$$+ ,
}$$- .
=$$/ 0
string$$1 7
.$$7 8
Empty$$8 =
;$$= >
[&& 	
BsonElement&&	 
(&& 
$str&& "
)&&" #
]&&# $
public'' 

Coordinate'' 
OrderCoords'' %
{''& '
get''( +
;''+ ,
set''- 0
;''0 1
}''2 3
=''4 5
new''6 9

Coordinate'': D
(''D E
)''E F
;''F G
[)) 	
BsonElement))	 
()) 
$str)) 
)))  
]))  !
public** 
Customer** 
Customer**  
{**! "
get**# &
;**& '
set**( +
;**+ ,
}**- .
=**/ 0
new**1 4
Customer**5 =
(**= >
)**> ?
;**? @
[,, 	
BsonElement,,	 
(,, 
$str,, 
),, 
],, 
public-- 
string-- 
TeamId-- 
{-- 
get-- "
;--" #
set--$ '
;--' (
}--) *
=--+ ,
string--- 3
.--3 4
Empty--4 9
;--9 :
[// 	
BsonElement//	 
(// 
$str// $
)//$ %
]//% &
public00 
List00 
<00 
OrderTracking00 !
>00! "
OrderTracking00# 0
{001 2
get003 6
;006 7
set008 ;
;00; <
}00= >
=00? @
new00A D
List00E I
<00I J
OrderTracking00J W
>00W X
(00X Y
)00Y Z
;00Z [
}11 
}22 ¢
OC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\GeminiAI\Gemini.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
GeminiAI &
{ 
public 

class 
Gemini 
{ 
public 
List 
< 
string 
> 
History #
{$ %
get& )
;) *
set+ .
;. /
}0 1
=2 3
new4 7
List8 <
<< =
string= C
>C D
(D E
)E F
;F G
public 
string 
Message 
{ 
get  #
;# $
set% (
;( )
}* +
=, -
string. 4
.4 5
Empty5 :
;: ;
} 
} ∑	
mC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\StudentStoreDatabaseSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class (
StudentStoreDatabaseSettings -
:. /)
IStudentStoreDatabaseSettings0 M
{ 
public 
string "
StudentsCollectionName ,
{- .
get/ 2
;2 3
set4 7
;7 8
}9 :
=; <
string= C
.C D
EmptyD I
;I J
public 
string 
ConnectionString &
{' (
get) ,
;, -
set. 1
;1 2
}3 4
=5 6
string7 =
.= >
Empty> C
;C D
public 
string 
DatabaseName "
{# $
get% (
;( )
set* -
;- .
}/ 0
=1 2
string3 9
.9 :
Empty: ?
;? @
} 
}		 Ô
iC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\RefundCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class $
RefundCollectionSettings )
:* +!
MongoDatabaseSettings, A
,A B%
IRefundCollectionSettingsC \
{ 
public 
string  
RefundCollectionName *
{+ ,
get- 0
;0 1
set2 5
;5 6
}7 8
=9 :
string; A
.A B
EmptyB G
;G H
} 
} á
oC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\PlantingTeamCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class *
PlantingTeamCollectionSettings /
:0 1!
MongoDatabaseSettings2 G
,G H+
IPlantingTeamCollectionSettingsI h
{ 
public 
string &
PlantingTeamCollectionName 0
{1 2
get3 6
;6 7
set8 ;
;; <
}= >
=? @
stringA G
.G H
EmptyH M
;M N
} 
} è
qC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\PlantingMemberCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class ,
 PlantingMemberCollectionSettings 1
:2 3!
MongoDatabaseSettings4 I
,I J-
!IPlantingMemberCollectionSettingsK l
{ 
public 
string (
PlantingMemberCollectionName 2
{3 4
get5 8
;8 9
set: =
;= >
}? @
=A B
stringC I
.I J
EmptyJ O
;O P
} 
} Û
jC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\PackageCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class %
PackageCollectionSettings *
:+ ,!
MongoDatabaseSettings- B
,B C&
IPackageCollectionSettingsD ^
{ 
public 
string !
PackageCollectionName +
{, -
get. 1
;1 2
set3 6
;6 7
}8 9
=: ;
string< B
.B C
EmptyC H
;H I
} 
} á
oC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\OrganizationCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class *
OrganizationCollectionSettings /
:0 1!
MongoDatabaseSettings2 G
,G H+
IOrganizationCollectionSettingsI h
{ 
public 
string &
OrganizationCollectionName 0
{1 2
get3 6
;6 7
set8 ;
;; <
}= >
=? @
stringA G
.G H
EmptyH M
;M N
} 
} Î
hC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\OrderCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class #
OrderCollectionSettings (
:) *!
MongoDatabaseSettings+ @
,@ A$
IOrderCollectionSettingsB Z
{ 
public 
string 
OrderCollectionName )
{* +
get, /
;/ 0
set1 4
;4 5
}6 7
=8 9
string: @
.@ A
EmptyA F
;F G
} 
} §
fC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\MongoDatabaseSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class !
MongoDatabaseSettings &
:' ("
IMongoDatabaseSettings) ?
{ 
public 
string 
ConnectionString &
{' (
get) ,
;, -
set. 1
;1 2
}3 4
=5 6
string7 =
.= >
Empty> C
;C D
public 
string 
DatabaseName "
{# $
get% (
;( )
set* -
;- .
}/ 0
=1 2
string3 9
.9 :
Empty: ?
;? @
} 
} À
nC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\IStudentStoreDatabaseSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface )
IStudentStoreDatabaseSettings 2
{ 
string "
StudentsCollectionName %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
string 
ConnectionString 
{  !
get" %
;% &
set' *
;* +
}, -
string 
DatabaseName 
{ 
get !
;! "
set# &
;& '
}( )
}		 
}

 •
jC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\IRefundCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface %
IRefundCollectionSettings .
{ 
string  
RefundCollectionName #
{$ %
get& )
;) *
set+ .
;. /
}0 1
} 
} ∑
pC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\IPlantingTeamCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface +
IPlantingTeamCollectionSettings 4
{ 
string &
PlantingTeamCollectionName )
{* +
get, /
;/ 0
set1 4
;4 5
}6 7
} 
} Ω
rC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\IPlantingMemberCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface -
!IPlantingMemberCollectionSettings 6
{ 
string (
PlantingMemberCollectionName +
{, -
get. 1
;1 2
set3 6
;6 7
}8 9
} 
} ®
kC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\IPackageCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface &
IPackageCollectionSettings /
{ 
string !
PackageCollectionName $
{% &
get' *
;* +
set, /
;/ 0
}1 2
} 
} ∑
pC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\IOrganizationCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface +
IOrganizationCollectionSettings 4
{ 
string &
OrganizationCollectionName )
{* +
get, /
;/ 0
set1 4
;4 5
}6 7
} 
} ¢
iC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\IOrderCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface $
IOrderCollectionSettings -
{ 
string 
OrderCollectionName "
{# $
get% (
;( )
set* -
;- .
}/ 0
} 
} ß
gC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\IMongoDatabaseSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface "
IMongoDatabaseSettings +
{ 
string 
ConnectionString 
{  !
get" %
;% &
set' *
;* +
}, -
string 
DatabaseName 
{ 
get !
;! "
set# &
;& '
}( )
} 
} ´
lC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\ICustomerCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface '
ICustomerCollectionSettings 0
{ 
string "
CustomerCollectionName %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
} 
} ±
nC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\ICoordinateCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface )
ICoordinateCollectionSettings 2
{ 
string $
CoordinateCollectionName '
{( )
get* -
;- .
set/ 2
;2 3
}4 5
} 
} ∑
pC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\ICertificatesCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface +
ICertificatesCollectionSettings 4
{ 
string &
CertificatesCollectionName )
{* +
get, /
;/ 0
set1 4
;4 5
}6 7
} 
} ®
kC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\IBillingCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface &
IBillingCollectionSettings /
{ 
string !
BillingCollectionName $
{% &
get' *
;* +
set, /
;/ 0
}1 2
} 
} ü
hC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\IAuthCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

	interface #
IAuthCollectionSettings ,
{ 
string 
AuthCollectionName !
{" #
get$ '
;' (
set) ,
;, -
}. /
} 
} ˜
kC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\CustomerCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class &
CustomerCollectionSettings +
:, -!
MongoDatabaseSettings. C
,C D'
ICustomerCollectionSettingsE `
{ 
public 
string "
CustomerCollectionName ,
{- .
get/ 2
;2 3
set4 7
;7 8
}9 :
=; <
string= C
.C D
EmptyD I
;I J
} 
} ˇ
mC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\CoordinateCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class (
CoordinateCollectionSettings -
:. /!
MongoDatabaseSettings0 E
,E F)
ICoordinateCollectionSettingsG d
{ 
public 
string $
CoordinateCollectionName .
{/ 0
get1 4
;4 5
set6 9
;9 :
}; <
== >
string? E
.E F
EmptyF K
;K L
} 
} á
oC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\CertificatesCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class *
CertificatesCollectionSettings /
:0 1!
MongoDatabaseSettings2 G
,G H+
ICertificatesCollectionSettingsI h
{ 
public 
string &
CertificatesCollectionName 0
{1 2
get3 6
;6 7
set8 ;
;; <
}= >
=? @
stringA G
.G H
EmptyH M
;M N
} 
} Û
jC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\BillingCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class %
BillingCollectionSettings *
:+ ,!
MongoDatabaseSettings- B
,B C&
IBillingCollectionSettingsD ^
{ 
public 
string !
BillingCollectionName +
{, -
get. 1
;1 2
set3 6
;6 7
}8 9
=: ;
string< B
.B C
EmptyC H
;H I
} 
} Á
gC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\DatabaseSettings\AuthCollectionSettings.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
. 
DatabaseSettings .
{ 
public 

class "
AuthCollectionSettings '
:( )!
MongoDatabaseSettings* ?
,? @#
IAuthCollectionSettingsA X
{ 
public 
string 
AuthCollectionName (
{) *
get+ .
;. /
set0 3
;3 4
}5 6
=7 8
string9 ?
.? @
Empty@ E
;E F
} 
} ¶
HC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\Customer.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
Customer 
{ 
[		 	
BsonId			 
]		 
[

 	
BsonElement

	 
(

 
$str

 
)

 
]

 
public 
string 
CustId 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
string- 3
.3 4
Empty4 9
;9 :
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
string 
CustName 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
[ 	
BsonElement	 
( 
$str  
)  !
]! "
public 
string 
	CustEmail 
{  !
get" %
;% &
set' *
;* +
}, -
=. /
string0 6
.6 7
Empty7 <
;< =
} 
} ã
GC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\Billing.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
Billing 
{		 
[

 	
BsonId

	 
]

 
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
string 
BillId 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
string- 3
.3 4
Empty4 9
;9 :
[ 	
BsonElement	 
( 
$str !
)! "
]" #
public 
string 

BillStatus  
{! "
get# &
;& '
set( +
;+ ,
}- .
=/ 0
string1 7
.7 8
Empty8 =
;= >
[ 	
BsonElement	 
( 
$str &
)& '
]' (
public 
string 
PaymentIntentId %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
=4 5
string6 <
.< =
Empty= B
;B C
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
Order 
Order 
{ 
get  
;  !
set" %
;% &
}' (
=) *
new+ .
Order/ 4
(4 5
)5 6
;6 7
} 
} Ù
DC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\Auth.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
Auth 
{ 
[		 	
BsonId			 
]		 
[

 	
BsonElement

	 
(

 
$str

 
)

 
]

 
public 
string 
UserId 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
String- 3
.3 4
Empty4 9
;9 :
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
string 
Fullname 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
String/ 5
.5 6
Empty6 ;
;; <
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
string 
Username 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
String/ 5
.5 6
Empty6 ;
;; <
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
string 
Email 
{ 
get !
;! "
set# &
;& '
}( )
=* +
String, 2
.2 3
Empty3 8
;8 9
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
string 
Password 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
String/ 5
.5 6
Empty6 ;
;; <
[ 	
BsonElement	 
( 
$str 
) 
] 
public 
string 
Role 
{ 
get  
;  !
set" %
;% &
}' (
=) *
String+ 1
.1 2
Empty2 7
;7 8
[ 	
BsonElement	 
( 
$str !
)! "
]" #
public 
string 

ContactNum  
{! "
get# &
;& '
set( +
;+ ,
}- .
=/ 0
String1 7
.7 8
Empty8 =
;= >
} 
} É

JC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\Coordinate.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 

Coordinate 
{ 
[ 	
BsonId	 
] 
[		 	
BsonElement			 
(		 
$str		 
)		 
]		  
public

 
string

 
CoordId

 
{

 
get

  #
;

# $
set

% (
;

( )
}

* +
=

, -
string

. 4
.

4 5
Empty

5 :
;

: ;
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
double 
Latitude 
{  
get! $
;$ %
set& )
;) *
}+ ,
[ 	
BsonElement	 
( 
$str  
)  !
]! "
public 
double 
	Longitude 
{  !
get" %
;% &
set' *
;* +
}, -
} 
} Ñ
LC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Model\Certificates.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Model 
{ 
[ #
BsonIgnoreExtraElements 
] 
public 

class 
Certificates 
{ 
[		 	
BsonId			 
]		 
[

 	
BsonElement

	 
(

 
$str

 
)

 
]

 
public 
string 
CertId 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
string- 3
.3 4
Empty4 9
;9 :
[ 	
BsonElement	 
( 
$str 
) 
]  
public 
string 
OrderId 
{ 
get  #
;# $
set% (
;( )
}* +
=, -
string. 4
.4 5
Empty5 :
;: ;
[ 	
BsonElement	 
( 
$str 
)  
]  !
public 
string 
CustName 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
[ 	
BsonElement	 
( 
$str  
)  !
]! "
public 
string 
	CertImage 
{  !
get" %
;% &
set' *
;* +
}, -
=. /
string0 6
.6 7
Empty7 <
;< =
} 
} ç
_C:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\WeatherForecastController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
{ 
[ 
ApiController 
] 
[ 
Route 

(
 
$str 
) 
] 
public 

class %
WeatherForecastController *
:+ ,
ControllerBase- ;
{ 
private		 
static		 
readonly		 
string		  &
[		& '
]		' (
	Summaries		) 2
=		3 4
new		5 8
[		8 9
]		9 :
{

 	
$str 
, 
$str !
,! "
$str# +
,+ ,
$str- 3
,3 4
$str5 ;
,; <
$str= C
,C D
$strE L
,L M
$strN S
,S T
$strU a
,a b
$strc n
} 	
;	 

private 
readonly 
ILogger  
<  !%
WeatherForecastController! :
>: ;
_logger< C
;C D
public %
WeatherForecastController (
(( )
ILogger) 0
<0 1%
WeatherForecastController1 J
>J K
loggerL R
)R S
{ 	
_logger 
= 
logger 
; 
} 	
[ 	
HttpGet	 
( 
Name 
= 
$str ,
), -
]- .
public 
IEnumerable 
< 
WeatherForecast *
>* +
Get, /
(/ 0
)0 1
{ 	
return 

Enumerable 
. 
Range #
(# $
$num$ %
,% &
$num' (
)( )
.) *
Select* 0
(0 1
index1 6
=>7 9
new: =
WeatherForecast> M
{ 
Date 
= 
DateOnly 
.  
FromDateTime  ,
(, -
DateTime- 5
.5 6
Now6 9
.9 :
AddDays: A
(A B
indexB G
)G H
)H I
,I J
TemperatureC 
= 
Random %
.% &
Shared& ,
., -
Next- 1
(1 2
-2 3
$num3 5
,5 6
$num7 9
)9 :
,: ;
Summary 
= 
	Summaries #
[# $
Random$ *
.* +
Shared+ 1
.1 2
Next2 6
(6 7
	Summaries7 @
.@ A
LengthA G
)G H
]H I
} 
) 
. 
ToArray 
( 
) 
; 
} 	
}   
}!! ë)
XC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\StudentsController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
{ 
[		 
Route		 

(		
 
$str		 
)		 
]		 
[

 
ApiController

 
]

 
public 

class 
StudentsController #
:$ %
ControllerBase& 4
{ 
private 
readonly 
IStudentService (
studentService) 7
;7 8
public 
StudentsController !
(! "
IStudentService" 1
studentService2 @
)@ A
{ 	
this 
. 
studentService 
=  !
studentService" 0
;0 1
} 	
[ 	
HttpGet	 
] 
public 
ActionResult 
< 
List  
<  !
Student! (
>( )
>) *
Get+ .
(. /
)/ 0
{ 	
return 
studentService !
.! "
Get" %
(% &
)& '
;' (
} 	
[ 	
HttpGet	 
( 
$str 
) 
] 
public 
ActionResult 
< 
Student #
># $
Get% (
(( )
string) /
id0 2
)2 3
{ 	
var 
student 
= 
studentService (
.( )
Get) ,
(, -
id- /
)/ 0
;0 1
if   
(   
student   
==   
null   
)    
{!! 
return"" 
NotFound"" 
(""  
$"""  "
$str""" 4
{""4 5
id""5 7
}""7 8
$str""8 B
"""B C
)""C D
;""D E
}## 
return%% 
student%% 
;%% 
}&& 	
[)) 	
HttpPost))	 
])) 
public** 
ActionResult** 
<** 
Student** #
>**# $
Post**% )
(**) *
[*** +
FromBody**+ 3
]**3 4
Student**5 <
student**= D
)**D E
{++ 	
studentService,, 
.,, 
Create,, !
(,,! "
student,," )
),,) *
;,,* +
return.. 
CreatedAtRoute.. !
(..! "
nameof.." (
(..( )
Get..) ,
).., -
,..- .
new../ 2
{..3 4
id..5 7
=..8 9
student..: A
...A B
	StudentId..B K
}..L M
,..M N
student..O V
)..V W
;..W X
}// 	
[22 	
HttpPut22	 
(22 
$str22 
)22 
]22 
public33 
ActionResult33 
Put33 
(33  
string33  &
id33' )
,33) *
[33+ ,
FromBody33, 4
]334 5
Student336 =
student33> E
)33E F
{44 	
var55 
existingStudent55 
=55  !
studentService55" 0
.550 1
Get551 4
(554 5
id555 7
)557 8
;558 9
if77 
(77 
existingStudent77 
==77  "
null77# '
)77' (
{88 
return99 
NotFound99 
(99  
$"99  "
$str99" 4
{994 5
id995 7
}997 8
$str998 B
"99B C
)99C D
;99D E
}:: 
studentService<< 
.<< 
Update<< !
(<<! "
id<<" $
,<<$ %
student<<& -
)<<- .
;<<. /
return>> 
	NoContent>> 
(>> 
)>> 
;>> 
}?? 	
[BB 	

HttpDeleteBB	 
(BB 
$strBB 
)BB 
]BB 
publicCC 
ActionResultCC 
DeleteCC "
(CC" #
stringCC# )
idCC* ,
)CC, -
{DD 	
varEE 
studentEE 
=EE 
studentServiceEE (
.EE( )
GetEE) ,
(EE, -
idEE- /
)EE/ 0
;EE0 1
ifGG 
(GG 
studentGG 
==GG 
nullGG 
)GG  
{HH 
returnII 
NotFoundII 
(II  
$"II  "
$strII" 4
{II4 5
idII5 7
}II7 8
$strII8 B
"IIB C
)IIC D
;IID E
}JJ 
studentServiceLL 
.LL 
RemoveLL !
(LL! "
studentLL" )
.LL) *
	StudentIdLL* 3
)LL3 4
;LL4 5
returnNN 
OkNN 
(NN 
$"NN 
$strNN *
{NN* +
idNN+ -
}NN- .
$strNN. 6
"NN6 7
)NN7 8
;NN8 9
}OO 	
}PP 
}QQ û7
dC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\Stripe\StripePaymentController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
.# $
Stripe$ *
{ 
[ 
ApiController 
] 
[		 
Route		 

(		
 
$str		 
)		 
]		 
public

 

class

 #
StripePaymentController

 (
:

) *
ControllerBase

+ 9
{ 
[ 	
HttpPost	 
( 
$str )
)) *
]* +
public 
async 
Task 
< 
IActionResult '
>' (
CreatePaymentIntent) <
(< =
[= >
FromBody> F
]F G&
StripePaymentIntendRequestH b
requestc j
)j k
{ 	
var 
options 
= 
new &
PaymentIntentCreateOptions 8
{ 
Amount 
= 
request  
.  !
Amount! '
,' (
Currency 
= 
$str  
,  !#
AutomaticPaymentMethods '
=( )
new* -7
+PaymentIntentAutomaticPaymentMethodsOptions. Y
{ 
Enabled 
= 
true "
," #
} 
, 
} 
; 
var 
service 
= 
new  
PaymentIntentService 2
(2 3
)3 4
;4 5
var 
paymentIntent 
= 
await  %
service& -
.- .
CreateAsync. 9
(9 :
options: A
)A B
;B C
return 
Ok 
( 
new 
{ 
paymentIntentId +
=, -
paymentIntent. ;
.; <
Id< >
,> ?
clientSecret@ L
=M N
paymentIntentO \
.\ ]
ClientSecret] i
}j k
)k l
;l m
} 	
[!! 	
HttpPost!!	 
(!! 
$str!!  
)!!  !
]!!! "
public"" 
async"" 
Task"" 
<"" 
IActionResult"" '
>""' (
SendInvoice"") 4
(""4 5
[""5 6
FromBody""6 >
]""> ?
StripeInvoice""@ M
stripeInvoice""N [
)""[ \
{## 	
var$$ 
customerOptions$$ 
=$$  !
new$$" %!
CustomerCreateOptions$$& ;
{%% 
Name&& 
=&& 
stripeInvoice&& $
.&&$ %
CustName&&% -
,&&- .
Email'' 
='' 
stripeInvoice'' %
.''% &
	CustEmail''& /
,''/ 0
}(( 
;(( 
var** 
customerService** 
=**  !
new**" %
CustomerService**& 5
(**5 6
)**6 7
;**7 8
var++ 
customer++ 
=++ 
await++  
customerService++! 0
.++0 1
CreateAsync++1 <
(++< =
customerOptions++= L
)++L M
;++M N
var-- 
invoiceItemOptions-- "
=--# $
new--% ($
InvoiceItemCreateOptions--) A
{.. 
Customer// 
=// 
customer// #
.//# $
Id//$ &
,//& '
Amount00 
=00 
stripeInvoice00 &
.00& '
Amount00' -
,00- .
Currency11 
=11 
$str11  
,11  !
Description22 
=22 
stripeInvoice22 +
.22+ ,
Description22, 7
,227 8
}33 
;33 
var55 
invoiceItemService55 "
=55# $
new55% (
InvoiceItemService55) ;
(55; <
)55< =
;55= >
await66 
invoiceItemService66 $
.66$ %
CreateAsync66% 0
(660 1
invoiceItemOptions661 C
)66C D
;66D E
var88 
invoiceOptions88 
=88  
new88! $ 
InvoiceCreateOptions88% 9
{99 
Customer:: 
=:: 
customer:: #
.::# $
Id::$ &
,::& '
CollectionMethod;;  
=;;! "
$str;;# 1
,;;1 2
DaysUntilDue<< 
=<< 
$num<< !
,<<! "
}== 
;== 
var?? 
invoiceService?? 
=??  
new??! $
InvoiceService??% 3
(??3 4
)??4 5
;??5 6
var@@ 
invoice@@ 
=@@ 
await@@ 
invoiceService@@  .
.@@. /
CreateAsync@@/ :
(@@: ;
invoiceOptions@@; I
)@@I J
;@@J K
varBB 
finalInvoiceBB 
=BB 
awaitBB $
invoiceServiceBB% 3
.BB3 4 
FinalizeInvoiceAsyncBB4 H
(BBH I
invoiceBBI P
.BBP Q
IdBBQ S
)BBS T
;BBT U
returnDD 
OkDD 
(DD 
newDD 
{DD 

invoiceUrlDD &
=DD' (
finalInvoiceDD) 5
.DD5 6
HostedInvoiceUrlDD6 F
}DDG H
)DDH I
;DDI J
}EE 	
[GG 	
HttpPostGG	 
(GG 
$strGG "
)GG" #
]GG# $
publicHH 
asyncHH 
TaskHH 
<HH 
IActionResultHH '
>HH' (
RefundPaymentHH) 6
(HH6 7
[HH7 8
FromBodyHH8 @
]HH@ A
StripeRefundRequestHHB U
requestHHV ]
)HH] ^
{II 	
varJJ 
refundOptionsJJ 
=JJ 
newJJ  #
RefundCreateOptionsJJ$ 7
{KK 
PaymentIntentLL 
=LL 
requestLL  '
.LL' (
PaymentIntentIdLL( 7
,LL7 8
AmountMM 
=MM 
requestMM  
.MM  !
AmountMM! '
,MM' (
}NN 
;NN 
varPP 
refundServicePP 
=PP 
newPP  #
RefundServicePP$ 1
(PP1 2
)PP2 3
;PP3 4
varQQ 
refundQQ 
=QQ 
awaitQQ 
refundServiceQQ ,
.QQ, -
CreateAsyncQQ- 8
(QQ8 9
refundOptionsQQ9 F
)QQF G
;QQG H
returnSS 
OkSS 
(SS 
newSS 
{SS 
refundIdSS $
=SS% &
refundSS' -
.SS- .
IdSS. 0
,SS0 1
statusSS2 8
=SS9 :
refundSS; A
.SSA B
StatusSSB H
}SSI J
)SSJ K
;SSK L
}TT 	
}UU 
}VV ¶@
VC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\RefundController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
{ 
[ 
Route 

(
 
$str 
) 
] 
[ 
ApiController 
] 
public		 

class		 
RefundController		 !
:		" #
ControllerBase		$ 2
{

 
private 
readonly 
IRefundService '
refundService( 5
;5 6
private 
readonly 
IOrderService &
orderService' 3
;3 4
private 
readonly 
IBillingService (
billingService) 7
;7 8
private 
readonly 
IEmailService &
emailService' 3
;3 4
public 
RefundController 
(  
IRefundService  .
refundService/ <
,< =
IOrderService> K
orderServiceL X
,X Y
IBillingServiceZ i
billingServicej x
,x y
IEmailService	z á
emailService
à î
)
î ï
{ 	
this 
. 
refundService 
=  
refundService! .
;. /
this 
. 
orderService 
= 
orderService  ,
;, -
this 
. 
billingService 
=  !
billingService" 0
;0 1
this 
. 
emailService 
= 
emailService  ,
;, -
} 	
[ 	
HttpGet	 
] 
public 
ActionResult 
< 
List  
<  !
Refund! '
>' (
>( ) 
GetAllRefundsByOrgID* >
(> ?
string? E
orgIdF K
)K L
{ 	
return 
refundService  
.  ! 
GetAllRefundsByOrgID! 5
(5 6
orgId6 ;
); <
;< =
} 	
[ 	
HttpPost	 
] 
public 
ActionResult 
< 
Refund "
>" #
	AddRefund$ -
(- .
[. /
FromBody/ 7
]7 8
Refund9 ?
refund@ F
)F G
{   	
var"" 

lastRefund"" 
="" 
refundService"" *
.""* +
GetAllRefunds""+ 8
(""8 9
)""9 :
."": ;
LastOrDefault""; H
(""H I
)""I J
;""J K
string## 
numericPartRef## !
=##" #
new##$ '
string##( .
(##. /

lastRefund##/ 9
?##9 :
.##: ;
RefundId##; C
.##C D
Where##D I
(##I J
char##J N
.##N O
IsDigit##O V
)##V W
.##W X
ToArray##X _
(##_ `
)##` a
)##a b
;##b c
var$$ 
lastRefundId$$ 
=$$ 

lastRefund$$ )
==$$* ,
null$$- 1
?$$2 3
$num$$4 5
:$$6 7
int$$8 ;
.$$; <
Parse$$< A
($$A B
numericPartRef$$B P
)$$P Q
;$$Q R
string%% 
newRefundId%% 
=%%  
$str%%! &
+%%' (
(%%) *
lastRefundId%%* 6
+%%7 8
$num%%9 :
)%%: ;
.%%; <
ToString%%< D
(%%D E
$str%%E J
)%%J K
;%%K L
refund'' 
.'' 
RefundId'' 
='' 
newRefundId'' )
;'') *
refund(( 
.(( 
RefundStatus(( 
=((  !
$str((" +
;((+ ,
string++ 
subject++ 
=++ 
newRefundId++ (
+++) *
$str+++ F
;++F G
string,, 
body,, 
=,, 
$str,, A
+,,B C
refund,,D J
.,,J K
Order,,K P
.,,P Q
Customer,,Q Y
.,,Y Z
CustName,,Z b
+,,c d
$str,,e l
;,,l m
body-- 
+=-- 
$str	-- ä
;
--ä ã
body.. 
+=.. 
$str.. @
;..@ A
body// 
+=// 
$str// n
;//n o
emailService22 
.22 
	EmailUser22 "
(22" #
refund22# )
.22) *
Order22* /
.22/ 0
Customer220 8
.228 9
	CustEmail229 B
,22B C
subject22D K
,22K L
body22M Q
)22Q R
;22R S
return44 
refundService44  
.44  !
	AddRefund44! *
(44* +
refund44+ 1
)441 2
;442 3
}55 	
[77 	
HttpPut77	 
(77 
$str77 
)77 
]77 
public88 
ActionResult88 (
UpdateRefundStatusByRefundId88 8
(888 9
string889 ?
refundId88@ H
,88H I
[88J K
FromBody88K S
]88S T
Refund88U [
refundIn88\ d
)88d e
{99 	
string:: 
subject:: 
=:: 
refundId:: %
+::& '
$str::( B
;::B C
string;; 
body;; 
=;; 
$str;; A
+;;B C
refundIn;;D L
.;;L M
Order;;M R
.;;R S
Customer;;S [
.;;[ \
CustName;;\ d
+;;e f
$str;;g n
;;;n o
body<< 
+=<< 
$str	<< ∫
;
<<∫ ª
body== 
+=== 
$str== @
;==@ A
body>> 
+=>> 
$str>> n
;>>n o
ifAA 
(AA 
refundInAA 
.AA 
RefundStatusAA %
==AA& (
$strAA) 4
)AA4 5
{BB 
refundInCC 
.CC 
OrderCC 
.CC 
OrderStatusCC *
=CC+ ,
$strCC- 7
;CC7 8
emailServiceEE 
.EE 
	EmailUserEE &
(EE& '
refundInEE' /
.EE/ 0
OrderEE0 5
.EE5 6
CustomerEE6 >
.EE> ?
	CustEmailEE? H
,EEH I
subjectEEJ Q
,EEQ R
bodyEES W
)EEW X
;EEX Y
orderServiceGG 
.GG  
UpdateOrderByOrderIdGG 1
(GG1 2
refundInGG2 :
.GG: ;
OrderGG; @
.GG@ A
OrderIdGGA H
,GGH I
refundInGGJ R
.GGR S
OrderGGS X
)GGX Y
;GGY Z
billingServiceJJ 
.JJ $
UpdateBillingOrderStatusJJ 7
(JJ7 8
refundInJJ8 @
.JJ@ A
OrderJJA F
.JJF G
OrderIdJJG N
,JJN O
refundInJJP X
.JJX Y
OrderJJY ^
)JJ^ _
;JJ_ `
}KK 
refundServiceMM 
.MM (
UpdateRefundStatusByRefundIdMM 6
(MM6 7
refundIdMM7 ?
,MM? @
refundInMMA I
)MMI J
;MMJ K
returnOO 
OkOO 
(OO 
newOO 
{OO 
messageOO #
=OO$ %
$strOO& 6
,OO6 7
refundInOO8 @
}OOA B
)OOB C
;OOC D
}PP 	
[RR 	

HttpDeleteRR	 
(RR 
$strRR  
)RR  !
]RR! "
publicSS 
ActionResultSS "
DeleteRefundByRefundIdSS 2
(SS2 3
stringSS3 9
refundIdSS: B
)SSB C
{TT 	
refundServiceUU 
.UU "
DeleteRefundByRefundIdUU 0
(UU0 1
refundIdUU1 9
)UU9 :
;UU: ;
returnVV 
OkVV 
(VV 
)VV 
;VV 
}WW 	
}XX 
}YY ÓI
\C:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\PlantingTeamController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
{ 
[ 
Route 

(
 
$str 
) 
] 
[		 
ApiController		 
]		 
public

 

class

 "
PlantingTeamController

 '
:

( )
ControllerBase

* 8
{ 
private 
readonly  
IPlantingTeamService -
plantingTeamService. A
;A B
private 
readonly  
IOrganizationService -
organizationService. A
;A B
public "
PlantingTeamController %
(% & 
IPlantingTeamService& :
plantingTeamService; N
,N O 
IOrganizationServiceP d
organizationServicee x
)x y
{ 	
this 
. 
plantingTeamService $
=% &
plantingTeamService' :
;: ;
this 
. 
organizationService $
=% &
organizationService' :
;: ;
} 	
[ 	
HttpGet	 
] 
public 
ActionResult 
< 
List  
<  !
PlantingTeam! -
>- .
>. /
GetListPlantingTeam0 C
(C D
[D E
	FromQueryE N
]N O
stringP V
orgIdW \
)\ ]
{ 	
return 
plantingTeamService &
.& '
GetPlantingTeams' 7
(7 8
orgId8 =
)= >
;> ?
} 	
[ 	
HttpGet	 
( 
$str 
) 
] 
public 
ActionResult 
< 
PlantingTeam (
>( )!
GetSinglePlantingTeam* ?
(? @
string@ F
teamIdG M
)M N
{ 	
var 
plantingTeam 
= 
plantingTeamService 2
.2 3
GetPlantingTeam3 B
(B C
teamIdC I
)I J
;J K
if   
(   
plantingTeam   
==   
null   #
)  # $
{!! 
return"" 
NotFound"" 
(""  
$"""  "
$str""" :
{"": ;
teamId""; A
}""A B
$str""B L
"""L M
)""M N
;""N O
}## 
return%% 
plantingTeam%% 
;%%  
}&& 	
[(( 	
HttpPost((	 
](( 
public)) 
ActionResult)) 
<)) 
PlantingTeam)) (
>))( )
Post))* .
()). /
[))/ 0
FromBody))0 8
]))8 9
PlantingTeam)): F
plantingTeam))G S
,))S T
[))U V
	FromQuery))V _
]))_ `
string))a g
orgId))h m
)))m n
{** 	
Contract,, 
.,, 
Requires,, 
(,, 
plantingTeam,, *
!=,,+ -
null,,. 2
),,2 3
;,,3 4
Contract-- 
.-- 
Requires-- 
(-- 
orgId-- #
!=--$ &
null--' +
)--+ ,
;--, -
var00 
lastPlantingTeam00  
=00! "
plantingTeamService00# 6
.006 7
GetAllPlantingTeams007 J
(00J K
)00K L
.00L M
LastOrDefault00M Z
(00Z [
)00[ \
;00\ ]
string11 
numericPart11 
=11  
new11! $
string11% +
(11+ ,
lastPlantingTeam11, <
?11< =
.11= >
TeamId11> D
.11D E
Where11E J
(11J K
char11K O
.11O P
IsDigit11P W
)11W X
.11X Y
ToArray11Y `
(11` a
)11a b
)11b c
;11c d
var22 
lastId22 
=22 
lastPlantingTeam22 )
==22* ,
null22- 1
?222 3
$num224 5
:226 7
int228 ;
.22; <
Parse22< A
(22A B
numericPart22B M
)22M N
;22N O
string33 
newId33 
=33 
$str33 
+33  !
(33" #
lastId33# )
+33* +
$num33, -
)33- .
.33. /
ToString33/ 7
(337 8
$str338 =
)33= >
;33> ?
plantingTeam55 
!55 
.55 
TeamId55  
=55! "
newId55# (
;55( )
var88 
organization88 
=88 
organizationService88 2
.882 3
GetOrganization883 B
(88B C
orgId88C H
!88H I
)88I J
;88J K
organization99 
.99 
PlantingTeamIds99 (
.99( )
Add99) ,
(99, -
newId99- 2
)992 3
;993 4
organizationService;; 
.;;  ,
 UpdatePlantingTeamInOrganization;;  @
(;;@ A
orgId;;A F
!;;F G
,;;G H
organization;;I U
);;U V
;;;V W
plantingTeamService== 
.==  
CreatePlantingTeam==  2
(==2 3
plantingTeam==3 ?
)==? @
;==@ A
Contract@@ 
.@@ 
Ensures@@ 
(@@ 
plantingTeam@@ )
.@@) *
TeamId@@* 0
==@@1 3
newId@@4 9
)@@9 :
;@@: ;
ContractAA 
.AA 
AssertAA 
(AA 
organizationAA (
.AA( )
PlantingTeamIdsAA) 8
.AA8 9
ContainsAA9 A
(AAA B
newIdAAB G
)AAG H
)AAH I
;AAI J
returnCC 
OkCC 
(CC 
newCC 
{CC 
messageCC #
=CC$ %
$strCC& K
,CCK L
plantingTeamCCM Y
}CCZ [
)CC[ \
;CC\ ]
}DD 	
[FF 	
HttpPutFF	 
(FF 
$strFF 
)FF 
]FF 
publicGG 
ActionResultGG 
PutGG 
(GG  
stringGG  &
teamIdGG' -
,GG- .
[GG/ 0
FromBodyGG0 8
]GG8 9
PlantingTeamGG: F
plantingTeamGGG S
)GGS T
{HH 	
varII  
existingPlantingTeamII $
=II% &
plantingTeamServiceII' :
.II: ;
GetPlantingTeamII; J
(IIJ K
teamIdIIK Q
)IIQ R
;IIR S
ifKK 
(KK  
existingPlantingTeamKK $
==KK% '
nullKK( ,
)KK, -
{LL 
returnMM 
NotFoundMM 
(MM  
$"MM  "
$strMM" :
{MM: ;
teamIdMM; A
}MMA B
$strMMB L
"MML M
)MMM N
;MMN O
}NN 
plantingTeamServicePP 
.PP  
UpdatePlantingTeamPP  2
(PP2 3
teamIdPP3 9
,PP9 :
plantingTeamPP; G
)PPG H
;PPH I
returnRR 
OkRR 
(RR 
newRR 
{RR 
messageRR #
=RR$ %
$strRR& K
}RRK L
)RRL M
;RRM N
}SS 	
[UU 	

HttpDeleteUU	 
]UU 
publicVV 
ActionResultVV 
DeleteVV "
(VV" #
[VV# $
	FromQueryVV$ -
]VV- .
stringVV/ 5
teamIdVV6 <
)VV< =
{WW 	
varXX 
plantingTeamXX 
=XX 
plantingTeamServiceXX 2
.XX2 3
GetPlantingTeamXX3 B
(XXB C
teamIdXXC I
)XXI J
;XXJ K
ifZZ 
(ZZ 
plantingTeamZZ 
==ZZ 
nullZZ  $
)ZZ$ %
{[[ 
return\\ 
NotFound\\ 
(\\  
$"\\  "
$str\\" :
{\\: ;
teamId\\; A
}\\A B
$str\\B L
"\\L M
)\\M N
;\\N O
}]] 
var`` 
organization`` 
=`` 
organizationService`` 2
.``2 3
GetOrganization``3 B
(``B C
plantingTeam``C O
.``O P
OrgId``P U
)``U V
;``V W
ifbb 
(bb 
organizationbb 
!=bb 
nullbb  $
)bb$ %
{cc 
organizationdd 
.dd 
PlantingTeamIdsdd ,
.dd, -
Removedd- 3
(dd3 4
teamIddd4 :
)dd: ;
;dd; <
organizationServiceee #
.ee# $
UpdateOrganizationee$ 6
(ee6 7
organizationee7 C
.eeC D
OrgIdeeD I
,eeI J
organizationeeK W
)eeW X
;eeX Y
}ff 
plantingTeamServicehh 
.hh  
RemovePlantingTeamhh  2
(hh2 3
teamIdhh3 9
)hh9 :
;hh: ;
returnjj 
	NoContentjj 
(jj 
)jj 
;jj 
}kk 	
}ll 
}mm ﬂö
^C:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\PlantingMemberController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
{ 
[ 
Route 

(
 
$str 
) 
] 
[ 
ApiController 
] 
public		 

class		 $
PlantingMemberController		 )
:		* +
ControllerBase		, :
{

 
private 
readonly "
IPlantingMemberService /!
plantingMemberService0 E
;E F
private 
readonly  
IPlantingTeamService -
plantingTeamService. A
;A B
private 
readonly  
IOrganizationService -
organizationService. A
;A B
private 
readonly 
IAuthService %
authService& 1
;1 2
private 
readonly 
IEmailService &
emailService' 3
;3 4
public $
PlantingMemberController '
(' ("
IPlantingMemberService( >!
plantingMemberService? T
,T U 
IPlantingTeamServiceV j
plantingTeamServicek ~
,~ "
IOrganizationService
Ä î!
organizationService
ï ®
,
® ©
IAuthService
™ ∂
authService
∑ ¬
,
¬ √
IEmailService
ƒ —
emailService
“ ﬁ
)
ﬁ ﬂ
{ 	
this 
. !
plantingMemberService &
=' (!
plantingMemberService) >
;> ?
this 
. 
plantingTeamService $
=% &
plantingTeamService' :
;: ;
this 
. 
organizationService $
=% &
organizationService' :
;: ;
this 
. 
authService 
= 
authService *
;* +
this 
. 
emailService 
= 
emailService  ,
;, -
} 	
[ 	
HttpGet	 
] 
public 
ActionResult 
< 
List  
<  !
PlantingMember! /
>/ 0
>0 1
Get2 5
(5 6
)6 7
{ 	
return !
plantingMemberService (
.( )
GetPlantingMembers) ;
(; <
)< =
;= >
} 	
[   	
HttpGet  	 
(   
$str   
)   
]   
public!! 
ActionResult!! 
<!! 
List!!  
<!!  !
PlantingMember!!! /
>!!/ 0
>!!0 1(
GetUnassignedPlantingMembers!!2 N
(!!N O
[!!O P
	FromQuery!!P Y
]!!Y Z
string"" 
orgId"" 
)"" 
{## 	
return%% !
plantingMemberService%% (
.%%( )
GetPlantingMembers%%) ;
(%%; <
)%%< =
.%%= >
FindAll%%> E
(%%E F
pm%%F H
=>%%I K
pm%%L N
.%%N O
OrgId%%O T
==%%U W
orgId%%X ]
&&%%^ `
pm%%a c
.%%c d
TeamId%%d j
==%%k m
string%%n t
.%%t u
Empty%%u z
||%%{ }
pm	%%~ Ä
.
%%Ä Å
Status
%%Å á
==
%%à ä
$str
%%ã î
)
%%î ï
;
%%ï ñ
}&& 	
[(( 	
HttpGet((	 
((( 
$str((  
)((  !
]((! "
public)) 
ActionResult)) 
<)) 
List))  
<))  !
PlantingMember))! /
>))/ 0
>))0 1&
GetPlantingMembersByTeamId))2 L
())L M
string))M S
teamId))T Z
)))Z [
{** 	
return++ !
plantingMemberService++ (
.++( )
GetPlantingMembers++) ;
(++; <
)++< =
.++= >
FindAll++> E
(++E F
pm++F H
=>++I K
pm++L N
.++N O
TeamId++O U
==++V X
teamId++Y _
&&++` b
pm++c e
.++e f
Status++f l
==++m o
$str++p z
)++z {
;++{ |
},, 	
[.. 	
HttpGet..	 
(.. 
$str.. 
).. 
].. 
public// 
ActionResult// 
<// 
PlantingMember// *
>//* +
Get//, /
(/// 0
string//0 6
id//7 9
)//9 :
{00 	
var11 
plantingMember11 
=11  !
plantingMemberService11! 6
.116 7%
GetPlantingMemberByUserId117 P
(11P Q
id11Q S
)11S T
;11T U
if33 
(33 
plantingMember33 
==33 !
null33" &
)33& '
{44 
return55 
NotFound55 
(55  
$"55  "
$str55" ;
{55; <
id55< >
}55> ?
$str55? I
"55I J
)55J K
;55K L
}66 
return88 
plantingMember88 !
;88! "
}99 	
[;; 	
HttpPost;;	 
];; 
public<< 
ActionResult<< 
<<< 
PlantingMember<< *
><<* +
Post<<, 0
(<<0 1
[<<1 2
FromBody<<2 :
]<<: ;
Organization<<< H
organization<<I U
,<<U V
[<<W X
	FromQuery<<X a
]<<a b
string<<c i
userId<<j p
)<<p q
{== 	
var?? 
plantingMember?? 
=??  
new??! $
PlantingMember??% 3
(??3 4
)??4 5
;??5 6
varBB 
orgBB 
=BB 
organizationServiceBB )
.BB) *
GetOrganizationsBB* :
(BB: ;
)BB; <
.BB< =
FindBB= A
(BBA B
oBBB C
=>BBD F
oBBG H
.BBH I
OrgReferralBBI T
==BBU W
organizationBBX d
.BBd e
OrgReferralBBe p
)BBp q
;BBq r
ifEE 
(EE 
orgEE 
==EE 
nullEE 
)EE 
{FF 
returnGG 

BadRequestGG !
(GG! "
newGG" %
{GG& '
messageGG( /
=GG0 1
$strGG2 T
}GGU V
)GGV W
;GGW X
}HH 
plantingMemberJJ 
.JJ 
OrgIdJJ  
=JJ! "
orgJJ# &
.JJ& '
OrgIdJJ' ,
;JJ, -
varMM 
userMM 
=MM 
authServiceMM "
.MM" #
GetMM# &
(MM& '
userIdMM' -
)MM- .
;MM. /
plantingMemberNN 
.NN 
UserNN 
=NN  !
userNN" &
;NN& '
plantingMemberQQ 
.QQ 
StatusQQ !
=QQ" #
$strQQ$ -
;QQ- .
varTT 

lastMemberTT 
=TT !
plantingMemberServiceTT 2
.TT2 3
GetPlantingMembersTT3 E
(TTE F
)TTF G
.TTG H
LastOrDefaultTTH U
(TTU V
)TTV W
;TTW X
stringUU 
numericPartUU 
=UU  
newUU! $
stringUU% +
(UU+ ,

lastMemberUU, 6
?UU6 7
.UU7 8
MemberIdUU8 @
.UU@ A
WhereUUA F
(UUF G
charUUG K
.UUK L
IsDigitUUL S
)UUS T
.UUT U
ToArrayUUU \
(UU\ ]
)UU] ^
)UU^ _
;UU_ `
varVV 
lastIdVV 
=VV 

lastMemberVV #
==VV$ &
nullVV' +
?VV, -
$numVV. /
:VV0 1
intVV2 5
.VV5 6
ParseVV6 ;
(VV; <
numericPartVV< G
)VVG H
;VVH I
stringWW 
newIdWW 
=WW 
$strWW 
+WW  !
(WW" #
lastIdWW# )
+WW* +
$numWW, -
)WW- .
.WW. /
ToStringWW/ 7
(WW7 8
$strWW8 =
)WW= >
;WW> ?
plantingMemberYY 
.YY 
MemberIdYY #
=YY$ %
newIdYY& +
;YY+ ,!
plantingMemberService[[ !
.[[! " 
CreatePlantingMember[[" 6
([[6 7
plantingMember[[7 E
)[[E F
;[[F G
return]] 
Ok]] 
(]] 
new]] 
{]] 
message]] #
=]]$ %
$str	]]& ã
}
]]å ç
)
]]ç é
;
]]é è
}^^ 	
[`` 	
HttpPut``	 
(`` 
$str`` 
)`` 
]`` 
publicaa 
ActionResultaa 
Putaa 
(aa  
stringaa  &
idaa' )
,aa) *
[aa+ ,
FromBodyaa, 4
]aa4 5
PlantingMemberaa6 D
plantingMemberaaE S
)aaS T
{bb 	
varcc "
existingPlantingMembercc &
=cc' (!
plantingMemberServicecc) >
.cc> ?
GetPlantingMembercc? P
(ccP Q
idccQ S
)ccS T
;ccT U
vardd 
userdd 
=dd 
authServicedd "
.dd" #
Getdd# &
(dd& '"
existingPlantingMemberdd' =
.dd= >
Userdd> B
.ddB C
UserIdddC I
)ddI J
;ddJ K
stringff 
subjectff 
=ff 
$strff ?
;ff? @
stringgg 
bodygg 
=gg 
$str	gg ›
;
gg› ﬁ
ifii 
(ii "
existingPlantingMemberii &
==ii' )
nullii* .
)ii. /
{jj 
returnkk 
NotFoundkk 
(kk  
$"kk  "
$strkk" ;
{kk; <
idkk< >
}kk> ?
$strkk? I
"kkI J
)kkJ K
;kkK L
}ll 
emailServiceoo 
.oo 
	EmailUseroo "
(oo" #"
existingPlantingMemberoo# 9
.oo9 :
Useroo: >
.oo> ?
Emailoo? D
,ooD E
subjectooF M
,ooM N
bodyooO S
)ooS T
;ooT U
userrr 
.rr 
Rolerr 
=rr 
$strrr "
;rr" #
authServicess 
.ss 
Updatess 
(ss 
userss #
.ss# $
UserIdss$ *
,ss* +
userss, 0
)ss0 1
;ss1 2
plantingMemberuu 
.uu 
Useruu 
=uu  !
useruu" &
;uu& '!
plantingMemberServiceww !
.ww! " 
UpdatePlantingMemberww" 6
(ww6 7
idww7 9
,ww9 :
plantingMemberww; I
)wwI J
;wwJ K
varyy  
latestPlantingMemberyy $
=yy% &!
plantingMemberServiceyy' <
.yy< =
GetPlantingMemberyy= N
(yyN O
idyyO Q
)yyQ R
;yyR S
var|| 
plantingTeam|| 
=|| 
plantingTeamService|| 2
.||2 3
GetPlantingTeam||3 B
(||B C
plantingMember||C Q
.||Q R
TeamId||R X
)||X Y
;||Y Z
plantingTeam}} 
.}} 
PlantingMember}} '
.}}' (
Add}}( +
(}}+ , 
latestPlantingMember}}, @
)}}@ A
;}}A B
plantingTeamService 
.  
UpdatePlantingTeam  2
(2 3
plantingMember3 A
.A B
TeamIdB H
,H I
plantingTeamJ V
)V W
;W X
return
ÅÅ 
	NoContent
ÅÅ 
(
ÅÅ 
)
ÅÅ 
;
ÅÅ 
}
ÇÇ 	
[
ÑÑ 	
	HttpPatch
ÑÑ	 
(
ÑÑ 
$str
ÑÑ 
)
ÑÑ 
]
ÑÑ 
public
ÖÖ 
ActionResult
ÖÖ 
Patch
ÖÖ !
(
ÖÖ! "
string
ÖÖ" (
id
ÖÖ) +
,
ÖÖ+ ,
[
ÖÖ- .
FromBody
ÖÖ. 6
]
ÖÖ6 7
PlantingMember
ÖÖ8 F
plantingMember
ÖÖG U
)
ÖÖU V
{
ÜÜ 	
var
áá $
existingPlantingMember
áá &
=
áá' (#
plantingMemberService
áá) >
.
áá> ?
GetPlantingMember
áá? P
(
ááP Q
id
ááQ S
)
ááS T
;
ááT U
if
ââ 
(
ââ $
existingPlantingMember
ââ &
==
ââ' )
null
ââ* .
)
ââ. /
{
ää 
return
ãã 
NotFound
ãã 
(
ãã  
$"
ãã  "
$str
ãã" ;
{
ãã; <
id
ãã< >
}
ãã> ?
$str
ãã? I
"
ããI J
)
ããJ K
;
ããK L
}
åå #
plantingMemberService
éé !
.
éé! ""
UpdatePlantingMember
éé" 6
(
éé6 7
id
éé7 9
,
éé9 :
plantingMember
éé; I
)
ééI J
;
ééJ K
return
êê 
	NoContent
êê 
(
êê 
)
êê 
;
êê 
}
ëë 	
[
ìì 	
	HttpPatch
ìì	 
(
ìì 
$str
ìì &
)
ìì& '
]
ìì' (
public
îî 
ActionResult
îî 
PatchLeader
îî '
(
îî' (
string
îî( .
memberId
îî/ 7
,
îî7 8
[
îî9 :
FromBody
îî: B
]
îîB C
PlantingMember
îîD R
plantingMember
îîS a
)
îîa b
{
ïï 	
var
ññ $
existingPlantingMember
ññ &
=
ññ' (#
plantingMemberService
ññ) >
.
ññ> ?
GetPlantingMember
ññ? P
(
ññP Q
memberId
ññQ Y
)
ññY Z
;
ññZ [
if
òò 
(
òò $
existingPlantingMember
òò &
==
òò' )
null
òò* .
)
òò. /
{
ôô 
return
öö 
NotFound
öö 
(
öö  
$"
öö  "
$str
öö" ;
{
öö; <
memberId
öö< D
}
ööD E
$str
ööE O
"
ööO P
)
ööP Q
;
ööQ R
}
õõ #
plantingMemberService
ùù !
.
ùù! ""
UpdateLeaderOrMember
ùù" 6
(
ùù6 7
memberId
ùù7 ?
,
ùù? @
plantingMember
ùùA O
)
ùùO P
;
ùùP Q!
plantingTeamService
†† 
.
††  8
*UpdateIsLeaderPlantingMemberInPlantingTeam
††  J
(
††J K$
existingPlantingMember
††K a
.
††a b
TeamId
††b h
,
††h i
memberId
††j r
,
††r s
plantingMember††t Ç
.††Ç É
isLeader††É ã
)††ã å
;††å ç
return
¢¢ 
	NoContent
¢¢ 
(
¢¢ 
)
¢¢ 
;
¢¢ 
}
££ 	
[
•• 	
	HttpPatch
••	 
(
•• 
$str
•• &
)
••& '
]
••' (
public
¶¶ 
ActionResult
¶¶ 2
$RemovePlantingMemberFromPlantingTeam
¶¶ @
(
¶¶@ A
string
¶¶A G
memberId
¶¶H P
)
¶¶P Q
{
¶¶Q R
var
ßß 
plantingMember
ßß 
=
ßß  #
plantingMemberService
ßß! 6
.
ßß6 7
GetPlantingMember
ßß7 H
(
ßßH I
memberId
ßßI Q
)
ßßQ R
;
ßßR S
if
©© 
(
©© 
plantingMember
©© 
==
©© !
null
©©" &
)
©©& '
{
™™ 
return
´´ 
NotFound
´´ 
(
´´  
$"
´´  "
$str
´´" ;
{
´´; <
memberId
´´< D
}
´´D E
$str
´´E O
"
´´O P
)
´´P Q
;
´´Q R
}
¨¨ 
var
ØØ 
plantingTeam
ØØ 
=
ØØ !
plantingTeamService
ØØ 2
.
ØØ2 3
GetPlantingTeam
ØØ3 B
(
ØØB C
plantingMember
ØØC Q
.
ØØQ R
TeamId
ØØR X
)
ØØX Y
;
ØØY Z
plantingTeam
∞∞ 
.
∞∞ 
PlantingMember
∞∞ '
.
∞∞' (
	RemoveAll
∞∞( 1
(
∞∞1 2
pm
∞∞2 4
=>
∞∞5 7
pm
∞∞8 :
.
∞∞: ;
MemberId
∞∞; C
==
∞∞D F
memberId
∞∞G O
)
∞∞O P
;
∞∞P Q!
plantingTeamService
≤≤ 
.
≤≤   
UpdatePlantingTeam
≤≤  2
(
≤≤2 3
plantingMember
≤≤3 A
.
≤≤A B
TeamId
≤≤B H
,
≤≤H I
plantingTeam
≤≤J V
)
≤≤V W
;
≤≤W X
plantingMember
µµ 
.
µµ 
TeamId
µµ !
=
µµ" #
string
µµ$ *
.
µµ* +
Empty
µµ+ 0
;
µµ0 1#
plantingMemberService
∂∂ !
.
∂∂! ""
UpdatePlantingMember
∂∂" 6
(
∂∂6 7
memberId
∂∂7 ?
,
∂∂? @
plantingMember
∂∂A O
)
∂∂O P
;
∂∂P Q
return
∏∏ 
	NoContent
∏∏ 
(
∏∏ 
)
∏∏ 
;
∏∏ 
}
ππ 	
[
ªª 	

HttpDelete
ªª	 
]
ªª 
public
ºº 
ActionResult
ºº 
Delete
ºº "
(
ºº" #
[
ºº# $
	FromQuery
ºº$ -
]
ºº- .
string
ºº/ 5
memberId
ºº6 >
)
ºº> ?
{
ΩΩ 	
var
ææ 
plantingMember
ææ 
=
ææ  #
plantingMemberService
ææ! 6
.
ææ6 7
GetPlantingMember
ææ7 H
(
ææH I
memberId
ææI Q
)
ææQ R
;
ææR S
string
¿¿ 
subject
¿¿ 
=
¿¿ 
$str
¿¿ ?
;
¿¿? @
string
¡¡ 
body
¡¡ 
=
¡¡ 
$str¡¡ Ë
;¡¡Ë È
if
√√ 
(
√√ 
plantingMember
√√ 
==
√√ !
null
√√" &
)
√√& '
{
ƒƒ 
return
≈≈ 
NotFound
≈≈ 
(
≈≈  
$"
≈≈  "
$str
≈≈" ;
{
≈≈; <
memberId
≈≈< D
}
≈≈D E
$str
≈≈E O
"
≈≈O P
)
≈≈P Q
;
≈≈Q R
}
∆∆ 
emailService
…… 
.
…… 
	EmailUser
…… "
(
……" #
plantingMember
……# 1
.
……1 2
User
……2 6
.
……6 7
Email
……7 <
,
……< =
subject
……> E
,
……E F
body
……G K
)
……K L
;
……L M
var
ÃÃ 
user
ÃÃ 
=
ÃÃ 
authService
ÃÃ "
.
ÃÃ" #
Get
ÃÃ# &
(
ÃÃ& '
plantingMember
ÃÃ' 5
.
ÃÃ5 6
User
ÃÃ6 :
.
ÃÃ: ;
UserId
ÃÃ; A
)
ÃÃA B
;
ÃÃB C
user
ÕÕ 
.
ÕÕ 
Role
ÕÕ 
=
ÕÕ 
$str
ÕÕ 
;
ÕÕ 
authService
ŒŒ 
.
ŒŒ 
Update
ŒŒ 
(
ŒŒ 
user
ŒŒ #
.
ŒŒ# $
UserId
ŒŒ$ *
,
ŒŒ* +
user
ŒŒ, 0
)
ŒŒ0 1
;
ŒŒ1 2#
plantingMemberService
–– !
.
––! ""
RemovePlantingMember
––" 6
(
––6 7
memberId
––7 ?
)
––? @
;
––@ A
return
““ 
	NoContent
““ 
(
““ 
)
““ 
;
““ 
}
”” 	
}
‘‘ 
}’’ ·4
WC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\PackageController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
{ 
[ 
Route 

(
 
$str 
) 
] 
[		 
ApiController		 
]		 
public

 

class

 
PackageController

 "
:

# $
ControllerBase

% 3
{ 
private 
readonly 
IPackageService (
packageService) 7
;7 8
public 
PackageController  
(  !
IPackageService! 0
packageService1 ?
)? @
{ 	
this 
. 
packageService 
=  !
packageService" 0
;0 1
} 	
[ 	
HttpGet	 
] 
public 
ActionResult 
< 
List  
<  !
Package! (
>( )
>) *
GetPackagesByOrgId+ =
(= >
[> ?
	FromQuery? H
]H I
stringJ P
orgIdQ V
)V W
{ 	
return 
packageService !
.! " 
GetAllPackageByOrgID" 6
(6 7
orgId7 <
)< =
;= >
} 	
[ 	
HttpGet	 
( 
$str 
) 
] 
public 
ActionResult 
< 
Package #
># $
GetPackageByPackId% 7
(7 8
string8 >
packId? E
)E F
{ 	
var 
package 
= 
packageService (
.( )
GetPackageByPackId) ;
(; <
packId< B
)B C
;C D
if 
( 
package 
== 
null 
)  
{ 
return   
NotFound   
(    
$"    "
$str  " 4
{  4 5
packId  5 ;
}  ; <
$str  < F
"  F G
)  G H
;  H I
}!! 
return## 
package## 
;## 
}$$ 	
[&& 	
HttpPost&&	 
]&& 
public'' 
ActionResult'' 
<'' 
Package'' #
>''# $
Post''% )
('') *
[''* +
FromBody''+ 3
]''3 4
Package''5 <
package''= D
)''D E
{(( 	
var** 
lastPackage** 
=** 
packageService** ,
.**, -
GetAllPackages**- ;
(**; <
)**< =
.**= >
LastOrDefault**> K
(**K L
)**L M
;**M N
string++ 
numericPart++ 
=++  
new++! $
string++% +
(+++ ,
lastPackage++, 7
?++7 8
.++8 9
PackId++9 ?
.++? @
Where++@ E
(++E F
char++F J
.++J K
IsDigit++K R
)++R S
.++S T
ToArray++T [
(++[ \
)++\ ]
)++] ^
;++^ _
var,, 
lastId,, 
=,, 
lastPackage,, $
==,,% '
null,,( ,
?,,- .
$num,,/ 0
:,,1 2
int,,3 6
.,,6 7
Parse,,7 <
(,,< =
numericPart,,= H
),,H I
;,,I J
string-- 
newId-- 
=-- 
$str-- 
+--  !
(--" #
lastId--# )
+--* +
$num--, -
)--- .
.--. /
ToString--/ 7
(--7 8
$str--8 =
)--= >
;--> ?
package// 
.// 
PackId// 
=// 
newId// "
;//" #
packageService11 
.11 

AddPackage11 %
(11% &
package11& -
)11- .
;11. /
return33 
Ok33 
(33 
new33 
{33 
message33 "
=33# $
$str33% D
,33D E
package33F M
}33N O
)33O P
;33P Q
}44 	
[66 	
HttpPut66	 
(66 
$str66 
)66 
]66 
public77 
ActionResult77 
Put77 
(77  
string77  &
packId77' -
,77- .
[77/ 0
FromBody770 8
]778 9
Package77: A
package77B I
)77I J
{88 	
var99 
existingPackage99 
=99  !
packageService99" 0
.990 1
GetPackageByPackId991 C
(99C D
packId99D J
)99J K
;99K L
if;; 
(;; 
existingPackage;; 
==;;  "
null;;# '
);;' (
{<< 
return== 
NotFound== 
(==  
$"==  "
$str==" 4
{==4 5
packId==5 ;
}==; <
$str==< F
"==F G
)==G H
;==H I
}>> 
packageService@@ 
.@@ !
UpdatePackageByPackId@@ 0
(@@0 1
packId@@1 7
,@@7 8
package@@9 @
)@@@ A
;@@A B
returnBB 
OkBB 
(BB 
newBB 
{BB 
messageBB #
=BB$ %
$strBB& E
}BBF G
)BBG H
;BBH I
}CC 	
[EE 	

HttpDeleteEE	 
(EE 
$strEE 
)EE 
]EE  
publicFF 
ActionResultFF 
DeleteFF "
(FF" #
stringFF# )
packIdFF* 0
)FF0 1
{GG 	
varHH 
packageHH 
=HH 
packageServiceHH (
.HH( )
GetPackageByPackIdHH) ;
(HH; <
packIdHH< B
)HHB C
;HHC D
ifJJ 
(JJ 
packageJJ 
==JJ 
nullJJ 
)JJ  
{KK 
returnLL 
NotFoundLL 
(LL  
$"LL  "
$strLL" 4
{LL4 5
packIdLL5 ;
}LL; <
$strLL< F
"LLF G
)LLG H
;LLH I
}MM 
packageServiceOO 
.OO !
DeletePackageByPackIdOO 0
(OO0 1
packIdOO1 7
)OO7 8
;OO8 9
returnQQ 
OkQQ 
(QQ 
newQQ 
{QQ 
messageQQ #
=QQ$ %
$strQQ& E
}QQF G
)QQG H
;QQH I
}RR 	
}SS 
}TT ôi
\C:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\OrganizationController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
{ 
[ 
Route 

(
 
$str 
) 
] 
[ 
ApiController 
] 
public		 

class		 "
OrganizationController		 '
:		( )
ControllerBase		* 8
{

 
private 
readonly  
IOrganizationService -
organizationService. A
;A B
private 
readonly  
IPlantingTeamService -
plantingTeamService. A
;A B
private 
readonly "
IPlantingMemberService /!
plantingMemberService0 E
;E F
private 
readonly 
IPackageService (
packageService) 7
;7 8
private 
readonly 
IAuthService %
authService& 1
;1 2
public "
OrganizationController %
(% & 
IOrganizationService& :
organizationService; N
,N O
IAuthServiceP \
authService] h
,h i 
IPlantingTeamServicej ~ 
plantingTeamService	 í
,
í ì$
IPlantingMemberService
î ™#
plantingMemberService
´ ¿
,
¿ ¡
IPackageService
¬ —
packageService
“ ‡
)
‡ ·
{ 	
this 
. 
organizationService $
=% &
organizationService' :
;: ;
this 
. 
authService 
= 
authService *
;* +
this 
. 
plantingTeamService $
=% &
plantingTeamService' :
;: ;
this 
. !
plantingMemberService &
=' (!
plantingMemberService) >
;> ?
this 
. 
packageService 
=  !
packageService" 0
;0 1
} 	
[ 	
HttpGet	 
] 
public 
ActionResult 
< 
List  
<  !
Organization! -
>- .
>. /
Get0 3
(3 4
)4 5
{ 	
return 
organizationService &
.& '
GetOrganizations' 7
(7 8
)8 9
;9 :
} 	
[   	
HttpGet  	 
(   
$str   
)   
]   
public!! 
ActionResult!! 
<!! 
Organization!! (
>!!( )
Get!!* -
(!!- .
string!!. 4
id!!5 7
)!!7 8
{"" 	
var$$ 
organization$$ 
=$$ 
organizationService$$ 2
.$$2 3#
GetOrganizationByUserId$$3 J
($$J K
id$$K M
)$$M N
;$$N O
if&& 
(&& 
organization&& 
==&& 
null&&  $
)&&$ %
{'' 
return(( 
NotFound(( 
(((  
$"((  "
$str((" 9
{((9 :
id((: <
}((< =
$str((= G
"((G H
)((H I
;((I J
})) 
return++ 
organization++ 
;++  
},, 	
[.. 	
HttpPost..	 
].. 
public// 
ActionResult// 
<// 
Organization// (
>//( )
Post//* .
(//. /
[/// 0
FromBody//0 8
]//8 9
Organization//: F
organization//G S
,//S T
[//U V
	FromQuery//V _
]//_ `
string//a g
userId//h n
)//n o
{00 	
var22 
user22 
=22 
authService22 "
.22" #
Get22# &
(22& '
userId22' -
)22- .
;22. /
user55 
.55 
Role55 
=55 
$str55 &
;55& '
authService66 
.66 
Update66 
(66 
userId66 %
,66% &
user66' +
)66+ ,
;66, -
organization88 
.88 
User88 
=88 
user88  $
;88$ %
organization;; 
.;; 
OrgDateCreated;; '
=;;( )
DateTime;;* 2
.;;2 3
Now;;3 6
.;;6 7
ToString;;7 ?
(;;? @
$str;;@ L
);;L M
;;;M N
organization>> 
.>> 
OrgDateUpdated>> '
=>>( )
$str>>* ,
;>>, -
organizationAA 
.AA 
OrgReferralAA $
=AA% &
$strAA' )
;AA) *
varDD 
lastOrgDD 
=DD 
organizationServiceDD -
.DD- .
GetOrganizationsDD. >
(DD> ?
)DD? @
.DD@ A
LastOrDefaultDDA N
(DDN O
)DDO P
;DDP Q
stringEE 
numericPartEE 
=EE  
newEE! $
stringEE% +
(EE+ ,
lastOrgEE, 3
?EE3 4
.EE4 5
OrgIdEE5 :
.EE: ;
WhereEE; @
(EE@ A
charEEA E
.EEE F
IsDigitEEF M
)EEM N
.EEN O
ToArrayEEO V
(EEV W
)EEW X
)EEX Y
;EEY Z
varFF 
lastIdFF 
=FF 
lastOrgFF  
==FF! #
nullFF$ (
?FF) *
$numFF+ ,
:FF- .
intFF/ 2
.FF2 3
ParseFF3 8
(FF8 9
numericPartFF9 D
)FFD E
;FFE F
stringGG 
newIdGG 
=GG 
$strGG  
+GG! "
(GG# $
lastIdGG$ *
+GG+ ,
$numGG- .
)GG. /
.GG/ 0
ToStringGG0 8
(GG8 9
$strGG9 >
)GG> ?
;GG? @
organizationII 
.II 
OrgIdII 
=II  
newIdII! &
;II& '
organizationServiceKK 
.KK  
CreateOrganizationKK  2
(KK2 3
organizationKK3 ?
)KK? @
;KK@ A
returnMM 
OkMM 
(MM 
newMM 
{MM 
messageMM #
=MM$ %
$strMM& I
}MMJ K
)MMK L
;MML M
}NN 	
[PP 	
HttpPutPP	 
(PP 
$strPP 
)PP 
]PP 
publicQQ 
ActionResultQQ 
PutQQ 
(QQ  
stringQQ  &
idQQ' )
,QQ) *
[QQ+ ,
FromBodyQQ, 4
]QQ4 5
OrganizationQQ6 B
organizationQQC O
)QQO P
{RR 	
varSS  
existingOrganizationSS $
=SS% &
organizationServiceSS' :
.SS: ;
GetOrganizationSS; J
(SSJ K
idSSK M
)SSM N
;SSN O
ifUU 
(UU  
existingOrganizationUU $
==UU% '
nullUU( ,
)UU, -
{VV 
returnWW 
NotFoundWW 
(WW  
$"WW  "
$strWW" 9
{WW9 :
idWW: <
}WW< =
$strWW= G
"WWG H
)WWH I
;WWI J
}XX  
existingOrganization[[  
.[[  !
OrgReferral[[! ,
=[[- .
organization[[/ ;
.[[; <
OrgReferral[[< G
;[[G H
organizationService]] 
.]]  
CreateReferralCode]]  2
(]]2 3
id]]3 5
,]]5 6
organization]]7 C
)]]C D
;]]D E
return__ 
Ok__ 
(__ 
new__ 
{__ 
message__ #
=__$ %
$str__& I
}__J K
)__K L
;__L M
}`` 	
[bb 	
	HttpPatchbb	 
(bb 
$strbb 
)bb 
]bb 
publiccc 
ActionResultcc 
Patchcc !
(cc! "
stringcc" (
orgIdcc) .
,cc. /
[cc0 1
FromBodycc1 9
]cc9 :
Organizationcc; G
organizationccH T
)ccT U
{ccU V
vardd  
existingOrganizationdd $
=dd% &
organizationServicedd' :
.dd: ;
GetOrganizationdd; J
(ddJ K
orgIdddK P
)ddP Q
;ddQ R
ifff 
(ff  
existingOrganizationff $
==ff% '
nullff( ,
)ff, -
{gg 
returnhh 
NotFoundhh 
(hh  
$"hh  "
$strhh" 9
{hh9 :
orgIdhh: ?
}hh? @
$strhh@ J
"hhJ K
)hhK L
;hhL M
}ii  
existingOrganizationll  
.ll  !
PlantingTeamIdsll! 0
=ll1 2
organizationll3 ?
.ll? @
PlantingTeamIdsll@ O
;llO P
ifnn 
(nn 
organizationnn 
.nn 
Usernn !
!=nn" $
nullnn% )
)nn) *
{oo 
authServiceqq 
.qq 
Updateqq "
(qq" # 
existingOrganizationqq# 7
.qq7 8
Userqq8 <
.qq< =
UserIdqq= C
,qqC D
organizationqqE Q
.qqQ R
UserqqR V
)qqV W
;qqW X
}rr 
organizationuu 
.uu 
OrgDateUpdateduu '
=uu( )
DateTimeuu* 2
.uu2 3
Nowuu3 6
.uu6 7
ToStringuu7 ?
(uu? @
$struu@ L
)uuL M
;uuM N
organizationServiceww 
.ww  
UpdateOrganizationww  2
(ww2 3
orgIdww3 8
,ww8 9
organizationww: F
)wwF G
;wwG H
returnyy 
Okyy 
(yy 
newyy 
{yy 
messageyy #
=yy$ %
$stryy& I
}yyJ K
)yyK L
;yyL M
}zz 	
[|| 	

HttpDelete||	 
(|| 
$str|| 
)|| 
]|| 
public}} 
ActionResult}} 
Delete}} "
(}}" #
string}}# )
id}}* ,
)}}, -
{~~ 	
var 
organization 
= 
organizationService 2
.2 3
GetOrganization3 B
(B C
idC E
)E F
;F G
if
ÅÅ 
(
ÅÅ 
organization
ÅÅ 
==
ÅÅ 
null
ÅÅ  $
)
ÅÅ$ %
{
ÇÇ 
return
ÉÉ 
NotFound
ÉÉ 
(
ÉÉ  
$"
ÉÉ  "
$str
ÉÉ" 9
{
ÉÉ9 :
id
ÉÉ: <
}
ÉÉ< =
$str
ÉÉ= G
"
ÉÉG H
)
ÉÉH I
;
ÉÉI J
}
ÑÑ 
var
áá 
user
áá 
=
áá 
authService
áá "
.
áá" #
Get
áá# &
(
áá& '
organization
áá' 3
.
áá3 4
User
áá4 8
.
áá8 9
UserId
áá9 ?
)
áá? @
;
áá@ A
user
àà 
.
àà 
Role
àà 
=
àà 
$str
àà 
;
àà 
authService
ââ 
.
ââ 
Update
ââ 
(
ââ 
organization
ââ +
.
ââ+ ,
User
ââ, 0
.
ââ0 1
UserId
ââ1 7
,
ââ7 8
user
ââ9 =
)
ââ= >
;
ââ> ?
packageService
åå 
.
åå "
DeletePackageByOrgId
åå /
(
åå/ 0
id
åå0 2
)
åå2 3
;
åå3 4
foreach
èè 
(
èè 
var
èè 
teamId
èè 
in
èè  "
organization
èè# /
.
èè/ 0
PlantingTeamIds
èè0 ?
)
èè? @
{
êê 
var
ëë 
plantingTeam
ëë  
=
ëë! "!
plantingTeamService
ëë# 6
.
ëë6 7
GetPlantingTeam
ëë7 F
(
ëëF G
teamId
ëëG M
)
ëëM N
;
ëëN O
foreach
íí 
(
íí 
var
íí 
member
íí #
in
íí$ &
plantingTeam
íí' 3
.
íí3 4
PlantingMember
íí4 B
)
ííB C
{
ìì #
plantingMemberService
îî )
.
îî) *"
RemovePlantingMember
îî* >
(
îî> ?
member
îî? E
.
îîE F
MemberId
îîF N
)
îîN O
;
îîO P
}
ïï 
}
ññ 
foreach
ôô 
(
ôô 
var
ôô 
teamId
ôô 
in
ôô  "
organization
ôô# /
.
ôô/ 0
PlantingTeamIds
ôô0 ?
)
ôô? @
{
öö !
plantingTeamService
õõ #
.
õõ# $ 
RemovePlantingTeam
õõ$ 6
(
õõ6 7
teamId
õõ7 =
)
õõ= >
;
õõ> ?
}
úú !
organizationService
üü 
.
üü   
RemoveOrganization
üü  2
(
üü2 3
id
üü3 5
)
üü5 6
;
üü6 7
return
°° 
	NoContent
°° 
(
°° 
)
°° 
;
°° 
}
¢¢ 	
}
££ 
}§§ ¸÷
UC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\OrderController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
{ 
[		 
Route		 

(		
 
$str		 
)		 
]		 
[

 
ApiController

 
]

 
public 

class 
OrderController  
:! "
ControllerBase# 1
{ 
private 
readonly 
IOrderService &
orderService' 3
;3 4
private 
readonly 
ICustomerService )
customerService* 9
;9 :
private 
readonly 
ICoordinateService +
coordinateService, =
;= >
private 
readonly 
IBillingService (
billingService) 7
;7 8
private 
readonly 
IBlobService %
blobService& 1
;1 2
private 
readonly 
IEmailService &
emailService' 3
;3 4
private 
readonly 
ICertificateService ,
certificateService- ?
;? @
public 
OrderController 
( 
IOrderService ,
orderService- 9
,9 :
ICustomerService; K
customerServiceL [
,[ \
ICoordinateService] o
coordinateService	p Å
,
Å Ç
IBillingService
É í
billingService
ì °
,
° ¢
IBlobService
£ Ø
blobService
∞ ª
,
ª º
IEmailService
Ω  
emailService
À ◊
,
◊ ÿ!
ICertificateService
Ÿ Ï 
certificateService
Ì ˇ
)
ˇ Ä
{ 	
this 
. 
orderService 
= 
orderService  ,
;, -
this 
. 
customerService  
=! "
customerService# 2
;2 3
this 
. 
coordinateService "
=# $
coordinateService% 6
;6 7
this 
. 
billingService 
=  !
billingService" 0
;0 1
this 
. 
blobService 
= 
blobService *
;* +
this 
. 
emailService 
= 
emailService  ,
;, -
this 
. 
certificateService #
=$ %
certificateService& 8
;8 9
} 	
[   	
HttpGet  	 
]   
public!! 
ActionResult!! 
<!! 
List!!  
<!!  !
Order!!! &
>!!& '
>!!' (
GetOrdersByOrgId!!) 9
(!!9 :
[!!: ;
	FromQuery!!; D
]!!D E
string!!F L
orgId!!M R
)!!R S
{"" 	
return## 
orderService## 
.##  
GetAllOrdersByOrgID##  3
(##3 4
orgId##4 9
)##9 :
;##: ;
}$$ 	
[&& 	
HttpGet&&	 
(&& 
$str&& 
)&&  
]&&  !
public'' 
ActionResult'' 
<'' 
List''  
<''  !
Order''! &
>''& '
>''' (
GetOrdersByTeamId'') :
('': ;
[''; <
	FromQuery''< E
]''E F
string''G M
teamId''N T
)''T U
{(( 	
return)) 
orderService)) 
.))   
GetAllOrdersByTeamID))  4
())4 5
teamId))5 ;
))); <
;))< =
}** 	
[,, 	
HttpGet,,	 
(,, 
$str,, 
),, 
],, 
public-- 
ActionResult-- 
<-- 
Order-- !
>--! "
GetOrderByOrderId--# 4
(--4 5
string--5 ;
orderId--< C
)--C D
{.. 	
var// 
order// 
=// 
orderService// $
.//$ %
GetOrderByOrderId//% 6
(//6 7
orderId//7 >
)//> ?
;//? @
if11 
(11 
order11 
==11 
null11 
)11 
{22 
return33 
NotFound33 
(33  
$"33  "
$str33" 2
{332 3
orderId333 :
}33: ;
$str33; E
"33E F
)33F G
;33G H
}44 
return66 
order66 
;66 
}77 	
[99 	
HttpGet99	 
(99 
$str99 
)99 
]99 
public:: 
async:: 
Task:: 
<:: 
IActionResult:: '
>::' (
GetImage::) 1
(::1 2
[::2 3
	FromQuery::3 <
]::< =
string::> D

orderImage::E O
)::O P
{;; 	
try<< 
{== 
Uri?? 
uri?? 
=?? 
new?? 
Uri?? !
(??! "

orderImage??" ,
)??, -
;??- .
string@@ 
fileName@@ 
=@@  !
Path@@" &
.@@& '
GetFileName@@' 2
(@@2 3
uri@@3 6
.@@6 7
	LocalPath@@7 @
)@@@ A
;@@A B
varBB 
	imageDataBB 
=BB 
awaitBB  %
blobServiceBB& 1
.BB1 2
DownloadFileAsyncBB2 C
(BBC D
fileNameBBD L
)BBL M
;BBM N
stringCC 
contentTypeCC "
;CC" #
stringFF 
	extensionFF  
=FF! "
PathFF# '
.FF' (
GetExtensionFF( 4
(FF4 5
fileNameFF5 =
)FF= >
.FF> ?
ToLowerInvariantFF? O
(FFO P
)FFP Q
;FFQ R
switchGG 
(GG 
	extensionGG !
)GG! "
{HH 
caseII 
$strII 
:II  
caseJJ 
$strJJ  
:JJ  !
contentTypeKK #
=KK$ %
$strKK& 2
;KK2 3
breakLL 
;LL 
caseMM 
$strMM 
:MM  
contentTypeNN #
=NN$ %
$strNN& 1
;NN1 2
breakOO 
;OO 
casePP 
$strPP 
:PP  
contentTypeQQ #
=QQ$ %
$strQQ& 1
;QQ1 2
breakRR 
;RR 
defaultSS 
:SS 
contentTypeTT #
=TT$ %
$strTT& @
;TT@ A
breakUU 
;UU 
}VV 
returnXX 
FileXX 
(XX 
	imageDataXX %
,XX% &
contentTypeXX' 2
)XX2 3
;XX3 4
}YY 
catchZZ 
(ZZ 
	ExceptionZZ 
exZZ 
)ZZ  
{[[ 
return\\ 

StatusCode\\ !
(\\! "
$num\\" %
,\\% &
ex\\' )
.\\) *
Message\\* 1
)\\1 2
;\\2 3
}]] 
}^^ 	
[`` 	
HttpPost``	 
]`` 
publicaa 
ActionResultaa 
<aa 
Orderaa !
>aa! "
Postaa# '
(aa' (
[aa( )
FromBodyaa) 1
]aa1 2
Orderaa3 8
orderaa9 >
)aa> ?
{bb 	
vardd 
lastCustdd 
=dd 
customerServicedd *
.dd* +
GetAllCustomersdd+ :
(dd: ;
)dd; <
.dd< =
LastOrDefaultdd= J
(ddJ K
)ddK L
;ddL M
stringee 
numericPartCustee "
=ee# $
newee% (
stringee) /
(ee/ 0
lastCustee0 8
?ee8 9
.ee9 :
CustIdee: @
.ee@ A
WhereeeA F
(eeF G
chareeG K
.eeK L
IsDigiteeL S
)eeS T
.eeT U
ToArrayeeU \
(ee\ ]
)ee] ^
)ee^ _
;ee_ `
varff 

lastCustIdff 
=ff 
lastCustff %
==ff& (
nullff) -
?ff. /
$numff0 1
:ff2 3
intff4 7
.ff7 8
Parseff8 =
(ff= >
numericPartCustff> M
)ffM N
;ffN O
stringgg 
	newCustIdgg 
=gg 
$strgg #
+gg$ %
(gg& '

lastCustIdgg' 1
+gg2 3
$numgg4 5
)gg5 6
.gg6 7
ToStringgg7 ?
(gg? @
$strgg@ E
)ggE F
;ggF G
orderii 
.ii 
Customerii 
.ii 
CustIdii !
=ii" #
	newCustIdii$ -
;ii- .
customerServicekk 
.kk 
AddCustomerkk '
(kk' (
orderkk( -
.kk- .
Customerkk. 6
)kk6 7
;kk7 8
varnn 
	lastOrdernn 
=nn 
orderServicenn (
.nn( )
GetAllOrdersnn) 5
(nn5 6
)nn6 7
.nn7 8
LastOrDefaultnn8 E
(nnE F
)nnF G
;nnG H
stringoo 
numericPartoo 
=oo  
newoo! $
stringoo% +
(oo+ ,
	lastOrderoo, 5
?oo5 6
.oo6 7
OrderIdoo7 >
.oo> ?
Whereoo? D
(ooD E
charooE I
.ooI J
IsDigitooJ Q
)ooQ R
.ooR S
ToArrayooS Z
(ooZ [
)oo[ \
)oo\ ]
;oo] ^
varpp 
lastIdpp 
=pp 
	lastOrderpp "
==pp# %
nullpp& *
?pp+ ,
$numpp- .
:pp/ 0
intpp1 4
.pp4 5
Parsepp5 :
(pp: ;
numericPartpp; F
)ppF G
;ppG H
stringqq 
newIdqq 
=qq 
$strqq 
+qq  !
(qq" #
lastIdqq# )
+qq* +
$numqq, -
)qq- .
.qq. /
ToStringqq/ 7
(qq7 8
$strqq8 =
)qq= >
;qq> ?
orderss 
.ss 
OrderIdss 
=ss 
newIdss !
;ss! "
ordervv 
.vv 
OrderDateCreatedvv "
=vv# $
DateTimevv% -
.vv- .
Nowvv. 1
.vv1 2
ToStringvv2 :
(vv: ;
$strvv; G
)vvG H
;vvH I
varyy 
orderTrackingyy 
=yy 
newyy  #
OrderTrackingyy$ 1
{zz 
TrackDescription{{  
={{! "
$str{{# +
+{{, -
newId{{. 3
+{{4 5
$str{{6 @
,{{@ A
	TrackDate|| 
=|| 
order|| !
.||! "
OrderDateCreated||" 2
,||2 3
}}} 
;}} 
order 
. 
OrderTracking 
.  
Add  #
(# $
orderTracking$ 1
)1 2
;2 3
string
ÅÅ 
subject
ÅÅ 
=
ÅÅ 
newId
ÅÅ "
+
ÅÅ# $
$str
ÅÅ% 5
;
ÅÅ5 6
string
ÉÉ 
body
ÉÉ 
=
ÉÉ 
orderService
ÉÉ &
.
ÉÉ& '
EmailOrderCreated
ÉÉ' 8
(
ÉÉ8 9
order
ÉÉ9 >
.
ÉÉ> ?
Customer
ÉÉ? G
.
ÉÉG H
CustName
ÉÉH P
,
ÉÉP Q
newId
ÉÉR W
,
ÉÉW X
order
ÉÉY ^
.
ÉÉ^ _

TotalPrice
ÉÉ_ i
,
ÉÉi j
order
ÉÉk p
.
ÉÉp q
	TotalTree
ÉÉq z
,
ÉÉz {
orderÉÉ| Å
)ÉÉÅ Ç
;ÉÉÇ É
emailService
ÖÖ 
.
ÖÖ 
	EmailUser
ÖÖ "
(
ÖÖ" #
order
ÖÖ# (
.
ÖÖ( )
Customer
ÖÖ) 1
.
ÖÖ1 2
	CustEmail
ÖÖ2 ;
,
ÖÖ; <
subject
ÖÖ= D
,
ÖÖD E
body
ÖÖF J
)
ÖÖJ K
;
ÖÖK L
orderService
ÜÜ 
.
ÜÜ 
AddOrder
ÜÜ !
(
ÜÜ! "
order
ÜÜ" '
)
ÜÜ' (
;
ÜÜ( )
return
àà 
order
àà 
;
àà 
}
ââ 	
[
ãã 	
HttpPut
ãã	 
(
ãã 
$str
ãã 
)
ãã 
]
ãã 
public
åå 
ActionResult
åå 
Put
åå 
(
åå  
string
åå  &
orderId
åå' .
,
åå. /
[
åå0 1
FromBody
åå1 9
]
åå9 :
Order
åå; @
order
ååA F
)
ååF G
{
çç 	
var
éé 
existingOrder
éé 
=
éé 
orderService
éé  ,
.
éé, -
GetOrderByOrderId
éé- >
(
éé> ?
orderId
éé? F
)
ééF G
;
ééG H
if
êê 
(
êê 
existingOrder
êê 
==
êê  
null
êê! %
)
êê% &
{
ëë 
return
íí 
NotFound
íí 
(
íí  
$"
íí  "
$str
íí" 2
{
íí2 3
orderId
íí3 :
}
íí: ;
$str
íí; E
"
ííE F
)
ííF G
;
ííG H
}
ìì 
orderService
ïï 
.
ïï "
UpdateOrderByOrderId
ïï -
(
ïï- .
orderId
ïï. 5
,
ïï5 6
order
ïï7 <
)
ïï< =
;
ïï= >
return
óó 
Ok
óó 
(
óó 
new
óó 
{
óó 
message
óó "
=
óó# $
$str
óó% B
,
óóB C
order
óóD I
}
óóJ K
)
óóK L
;
óóL M
}
òò 	
[
öö 	
	HttpPatch
öö	 
(
öö 
$str
öö  
)
öö  !
]
öö! "
public
õõ 
ActionResult
õõ 
Patch
õõ !
(
õõ! "
[
õõ" #
	FromQuery
õõ# ,
]
õõ, -
string
õõ. 4
orderId
õõ5 <
,
õõ< =
[
õõ> ?
	FromQuery
õõ? H
]
õõH I
string
õõJ P
teamId
õõQ W
)
õõW X
{
úú 	
var
ùù 
existingOrder
ùù 
=
ùù 
orderService
ùù  ,
.
ùù, -
GetOrderByOrderId
ùù- >
(
ùù> ?
orderId
ùù? F
)
ùùF G
;
ùùG H
if
üü 
(
üü 
existingOrder
üü 
==
üü  
null
üü! %
)
üü% &
{
†† 
return
°° 
NotFound
°° 
(
°°  
$"
°°  "
$str
°°" 2
{
°°2 3
orderId
°°3 :
}
°°: ;
$str
°°; E
"
°°E F
)
°°F G
;
°°G H
}
¢¢ 
var
§§ 
order
§§ 
=
§§ 
new
§§ 
Order
§§ !
{
•• 
OrderId
¶¶ 
=
¶¶ 
orderId
¶¶ !
,
¶¶! "
TeamId
ßß 
=
ßß 
teamId
ßß 
}
®® 
;
®® 
var
´´ 
orderTracking
´´ 
=
´´ 
new
´´  #
OrderTracking
´´$ 1
{
¨¨ 
TrackDescription
≠≠  
=
≠≠! "
$str
≠≠# +
+
≠≠, -
orderId
≠≠. 5
+
≠≠6 7
$str
≠≠8 L
+
≠≠M N
teamId
≠≠O U
,
≠≠U V
	TrackDate
ÆÆ 
=
ÆÆ 
DateTime
ÆÆ $
.
ÆÆ$ %
Now
ÆÆ% (
.
ÆÆ( )
ToString
ÆÆ) 1
(
ÆÆ1 2
$str
ÆÆ2 >
)
ÆÆ> ?
,
ÆÆ? @
}
ØØ 
;
ØØ 
orderService
±± 
.
±± 
AssignTeamToOrder
±± *
(
±±* +
orderId
±±+ 2
,
±±2 3
teamId
±±4 :
,
±±: ;
orderTracking
±±< I
)
±±I J
;
±±J K
billingService
¥¥ 
.
¥¥ &
UpdateBillingAssignOrder
¥¥ 3
(
¥¥3 4
orderId
¥¥4 ;
,
¥¥; <
teamId
¥¥= C
,
¥¥C D
orderTracking
¥¥E R
)
¥¥R S
;
¥¥S T
return
∂∂ 
Ok
∂∂ 
(
∂∂ 
new
∂∂ 
{
∂∂ 
message
∂∂ "
=
∂∂# $
$str
∂∂% C
,
∂∂C D
order
∂∂E J
}
∂∂K L
)
∂∂L M
;
∂∂M N
}
∑∑ 	
[
ππ 	
	HttpPatch
ππ	 
(
ππ 
$str
ππ "
)
ππ" #
]
ππ# $
public
∫∫ 
async
∫∫ 
Task
∫∫ 
<
∫∫ 
IActionResult
∫∫ '
>
∫∫' (
CompleteOrder
∫∫) 6
(
∫∫6 7
	IFormFile
∫∫7 @
	imageFile
∫∫A J
,
∫∫J K
	IFormFile
∫∫L U
certFile
∫∫V ^
,
∫∫^ _
[
∫∫` a
FromForm
∫∫a i
]
∫∫i j
string
∫∫k q
orderId
∫∫r y
,
∫∫y z
[
∫∫{ |
FromForm∫∫| Ñ
]∫∫Ñ Ö
string∫∫Ü å
customerEmail∫∫ç ö
,∫∫ö õ
[∫∫ú ù
FromForm∫∫ù •
]∫∫• ¶
string∫∫ß ≠
customerName∫∫Æ ∫
,∫∫∫ ª
[∫∫º Ω
FromForm∫∫Ω ≈
]∫∫≈ ∆
double∫∫« Õ
latitude∫∫Œ ÷
,∫∫÷ ◊
[∫∫ÿ Ÿ
FromForm∫∫Ÿ ·
]∫∫· ‚
double∫∫„ È
	longitude∫∫Í Û
)∫∫Û Ù
{
ªª 	
var
ºº 
existingOrder
ºº 
=
ºº 
orderService
ºº  ,
.
ºº, -
GetOrderByOrderId
ºº- >
(
ºº> ?
orderId
ºº? F
)
ººF G
;
ººG H
if
ææ 
(
ææ 
existingOrder
ææ 
==
ææ  
null
ææ! %
)
ææ% &
{
øø 
return
¿¿ 
NotFound
¿¿ 
(
¿¿  
$"
¿¿  "
$str
¿¿" 2
{
¿¿2 3
orderId
¿¿3 :
}
¿¿: ;
$str
¿¿; E
"
¿¿E F
)
¿¿F G
;
¿¿G H
}
¡¡ 
var
ƒƒ 
fileExtension
ƒƒ 
=
ƒƒ 
Path
ƒƒ  $
.
ƒƒ$ %
GetExtension
ƒƒ% 1
(
ƒƒ1 2
	imageFile
ƒƒ2 ;
.
ƒƒ; <
FileName
ƒƒ< D
)
ƒƒD E
;
ƒƒE F
var
≈≈ 
imageUrl
≈≈ 
=
≈≈ 
await
≈≈  
blobService
≈≈! ,
.
≈≈, -
UploadFileAsync
≈≈- <
(
≈≈< =
	imageFile
≈≈= F
.
≈≈F G
OpenReadStream
≈≈G U
(
≈≈U V
)
≈≈V W
,
≈≈W X
$"
≈≈Y [
{
≈≈[ \
orderId
≈≈\ c
}
≈≈c d
$str
≈≈d j
{
≈≈j k
fileExtension
≈≈k x
}
≈≈x y
"
≈≈y z
)
≈≈z {
;
≈≈{ |
var
»» 
certUrl
»» 
=
»» 
await
»» 
blobService
»»  +
.
»»+ ,
UploadFileAsync
»», ;
(
»»; <
certFile
»»< D
.
»»D E
OpenReadStream
»»E S
(
»»S T
)
»»T U
,
»»U V
$"
»»W Y
{
»»Y Z
orderId
»»Z a
}
»»a b
$str
»»b k
"
»»k l
)
»»l m
;
»»m n
var
ÀÀ 
	lastCoord
ÀÀ 
=
ÀÀ 
coordinateService
ÀÀ -
.
ÀÀ- .
GetAllCoordinates
ÀÀ. ?
(
ÀÀ? @
)
ÀÀ@ A
.
ÀÀA B
LastOrDefault
ÀÀB O
(
ÀÀO P
)
ÀÀP Q
;
ÀÀQ R
string
ÃÃ 
numericPartCoord
ÃÃ #
=
ÃÃ$ %
new
ÃÃ& )
string
ÃÃ* 0
(
ÃÃ0 1
	lastCoord
ÃÃ1 :
?
ÃÃ: ;
.
ÃÃ; <
CoordId
ÃÃ< C
.
ÃÃC D
Where
ÃÃD I
(
ÃÃI J
char
ÃÃJ N
.
ÃÃN O
IsDigit
ÃÃO V
)
ÃÃV W
.
ÃÃW X
ToArray
ÃÃX _
(
ÃÃ_ `
)
ÃÃ` a
)
ÃÃa b
;
ÃÃb c
var
ÕÕ 
lastCoordId
ÕÕ 
=
ÕÕ 
	lastCoord
ÕÕ '
==
ÕÕ( *
null
ÕÕ+ /
?
ÕÕ0 1
$num
ÕÕ2 3
:
ÕÕ4 5
int
ÕÕ6 9
.
ÕÕ9 :
Parse
ÕÕ: ?
(
ÕÕ? @
numericPartCoord
ÕÕ@ P
)
ÕÕP Q
;
ÕÕQ R
string
ŒŒ 

newCoordId
ŒŒ 
=
ŒŒ 
$str
ŒŒ  $
+
ŒŒ% &
(
ŒŒ' (
lastCoordId
ŒŒ( 3
+
ŒŒ4 5
$num
ŒŒ6 7
)
ŒŒ7 8
.
ŒŒ8 9
ToString
ŒŒ9 A
(
ŒŒA B
$str
ŒŒB G
)
ŒŒG H
;
ŒŒH I
var
–– 
orderCoords
–– 
=
–– 
new
–– !

Coordinate
––" ,
{
—— 
CoordId
““ 
=
““ 

newCoordId
““ $
,
““$ %
Latitude
”” 
=
”” 
latitude
”” #
,
””# $
	Longitude
‘‘ 
=
‘‘ 
	longitude
‘‘ %
}
’’ 
;
’’ 
var
ÿÿ 
lastCert
ÿÿ 
=
ÿÿ  
certificateService
ÿÿ -
.
ÿÿ- . 
GetAllCertificates
ÿÿ. @
(
ÿÿ@ A
)
ÿÿA B
.
ÿÿB C
LastOrDefault
ÿÿC P
(
ÿÿP Q
)
ÿÿQ R
;
ÿÿR S
string
ŸŸ 
numericPartCert
ŸŸ "
=
ŸŸ# $
new
ŸŸ% (
string
ŸŸ) /
(
ŸŸ/ 0
lastCert
ŸŸ0 8
?
ŸŸ8 9
.
ŸŸ9 :
CertId
ŸŸ: @
.
ŸŸ@ A
Where
ŸŸA F
(
ŸŸF G
char
ŸŸG K
.
ŸŸK L
IsDigit
ŸŸL S
)
ŸŸS T
.
ŸŸT U
ToArray
ŸŸU \
(
ŸŸ\ ]
)
ŸŸ] ^
)
ŸŸ^ _
;
ŸŸ_ `
var
⁄⁄ 

lastCertId
⁄⁄ 
=
⁄⁄ 
lastCert
⁄⁄ %
==
⁄⁄& (
null
⁄⁄) -
?
⁄⁄. /
$num
⁄⁄0 1
:
⁄⁄2 3
int
⁄⁄4 7
.
⁄⁄7 8
Parse
⁄⁄8 =
(
⁄⁄= >
numericPartCert
⁄⁄> M
)
⁄⁄M N
;
⁄⁄N O
string
€€ 
	newCertId
€€ 
=
€€ 
$str
€€ #
+
€€$ %
(
€€& '

lastCertId
€€' 1
+
€€2 3
$num
€€4 5
)
€€5 6
.
€€6 7
ToString
€€7 ?
(
€€? @
$str
€€@ E
)
€€E F
;
€€F G
var
›› 
	orderCert
›› 
=
›› 
new
›› 
Certificates
››  ,
{
ﬁﬁ 
CertId
ﬂﬂ 
=
ﬂﬂ 
	newCertId
ﬂﬂ "
,
ﬂﬂ" #
OrderId
‡‡ 
=
‡‡ 
orderId
‡‡ !
,
‡‡! "
CustName
·· 
=
·· 
customerName
·· '
,
··' (
	CertImage
‚‚ 
=
‚‚ 
certUrl
‚‚ #
,
‚‚# $
}
„„ 
;
„„ 
existingOrder
ÂÂ 
.
ÂÂ 

OrderImage
ÂÂ $
=
ÂÂ% &
imageUrl
ÂÂ' /
;
ÂÂ/ 0
existingOrder
ÊÊ 
.
ÊÊ 
OrderCoords
ÊÊ %
=
ÊÊ& '
orderCoords
ÊÊ( 3
;
ÊÊ3 4
existingOrder
ÁÁ 
.
ÁÁ 
OrderStatus
ÁÁ %
=
ÁÁ& '
$str
ÁÁ( 3
;
ÁÁ3 4
var
ÍÍ 
orderTracking
ÍÍ 
=
ÍÍ 
new
ÍÍ  #
OrderTracking
ÍÍ$ 1
{
ÎÎ 
TrackDescription
ÏÏ  
=
ÏÏ! "
$str
ÏÏ# +
+
ÏÏ, -
orderId
ÏÏ. 5
+
ÏÏ6 7
$str
ÏÏ8 D
,
ÏÏD E
	TrackDate
ÌÌ 
=
ÌÌ 
DateTime
ÌÌ $
.
ÌÌ$ %
Now
ÌÌ% (
.
ÌÌ( )
ToString
ÌÌ) 1
(
ÌÌ1 2
$str
ÌÌ2 >
)
ÌÌ> ?
,
ÌÌ? @
}
ÓÓ 
;
ÓÓ 
existingOrder
 
.
 
OrderTracking
 '
.
' (
Add
( +
(
+ ,
orderTracking
, 9
)
9 :
;
: ;
string
ÛÛ 
subject
ÛÛ 
=
ÛÛ 
orderId
ÛÛ $
+
ÛÛ% &
$str
ÛÛ' 9
;
ÛÛ9 :
string
ÙÙ 
body
ÙÙ 
=
ÙÙ 
$str
ÙÙ !
+
ÙÙ" #
customerName
ÙÙ$ 0
+
ÙÙ1 2
$str
ÙÙ3 M
+
ÙÙN O
orderId
ÙÙP W
+
ÙÙX Y
$strÙÙZ ∫
;ÙÙ∫ ª
emailService
ˆˆ 
.
ˆˆ %
EmailUserWithAttachment
ˆˆ 0
(
ˆˆ0 1
customerEmail
ˆˆ1 >
,
ˆˆ> ?
orderId
ˆˆ@ G
,
ˆˆG H
subject
ˆˆI P
,
ˆˆP Q
body
ˆˆR V
,
ˆˆV W
	imageFile
ˆˆX a
,
ˆˆa b
certFile
ˆˆc k
)
ˆˆk l
;
ˆˆl m 
certificateService
˜˜ 
.
˜˜ !
GenerateCertificate
˜˜ 2
(
˜˜2 3
	orderCert
˜˜3 <
)
˜˜< =
;
˜˜= >
orderService
¯¯ 
.
¯¯ 
CompleteOrder
¯¯ &
(
¯¯& '
existingOrder
¯¯' 4
)
¯¯4 5
;
¯¯5 6
orderService
˘˘ 
.
˘˘ "
UpdateOrderByOrderId
˘˘ -
(
˘˘- .
orderId
˘˘. 5
,
˘˘5 6
existingOrder
˘˘7 D
)
˘˘D E
;
˘˘E F
coordinateService
˙˙ 
.
˙˙ 
AddCoordinate
˙˙ +
(
˙˙+ ,
orderCoords
˙˙, 7
)
˙˙7 8
;
˙˙8 9
billingService
˝˝ 
.
˝˝ (
UpdateBillingCompleteOrder
˝˝ 5
(
˝˝5 6
orderId
˝˝6 =
,
˝˝= >
existingOrder
˝˝? L
)
˝˝L M
;
˝˝M N
billingService
˛˛ 
.
˛˛ &
UpdateBillingOrderStatus
˛˛ 3
(
˛˛3 4
orderId
˛˛4 ;
,
˛˛; <
existingOrder
˛˛= J
)
˛˛J K
;
˛˛K L
return
ÄÄ 
Ok
ÄÄ 
(
ÄÄ 
new
ÄÄ 
{
ÄÄ 
message
ÄÄ #
=
ÄÄ$ %
$str
ÄÄ& E
}
ÄÄF G
)
ÄÄG H
;
ÄÄH I
}
ÅÅ 	
[
ÉÉ 	

HttpDelete
ÉÉ	 
(
ÉÉ 
$str
ÉÉ 
)
ÉÉ  
]
ÉÉ  !
public
ÑÑ 
ActionResult
ÑÑ 
Delete
ÑÑ "
(
ÑÑ" #
string
ÑÑ# )
orderId
ÑÑ* 1
)
ÑÑ1 2
{
ÖÖ 	
var
ÜÜ 
existingOrder
ÜÜ 
=
ÜÜ 
orderService
ÜÜ  ,
.
ÜÜ, -
GetOrderByOrderId
ÜÜ- >
(
ÜÜ> ?
orderId
ÜÜ? F
)
ÜÜF G
;
ÜÜG H
if
àà 
(
àà 
existingOrder
àà 
==
àà  
null
àà! %
)
àà% &
{
ââ 
return
ää 
NotFound
ää 
(
ää  
$"
ää  "
$str
ää" 2
{
ää2 3
orderId
ää3 :
}
ää: ;
$str
ää; E
"
ääE F
)
ääF G
;
ääG H
}
ãã 
orderService
çç 
.
çç "
DeleteOrderByOrderId
çç -
(
çç- .
orderId
çç. 5
)
çç5 6
;
çç6 7
return
èè 
Ok
èè 
(
èè 
new
èè 
{
èè 
message
èè "
=
èè# $
$str
èè% B
}
èèB C
)
èèC D
;
èèD E
}
êê 	
}
ëë 
}íí å
aC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\GeminiAI\GeminiAIController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
.# $
GeminiAI$ ,
{ 
[		 
ApiController		 
]		 
[

 
Route

 

(


 
$str

 
)

 
]

 
public 

class 
GeminiAIController #
:$ %
ControllerBase& 4
{ 
private 
readonly 
IGeminiAIService )
_geminiAIService* :
;: ;
public 
GeminiAIController !
(! "
IGeminiAIService" 2
geminiAIService3 B
)B C
{ 	
_geminiAIService 
= 
geminiAIService .
;. /
} 	
[ 	
HttpPost	 
] 
public 
async 
Task 
< 
IActionResult '
>' (
QueryGemini) 4
(4 5
[5 6
FromBody6 >
]> ?
Gemini@ F
requestG N
)N O
{ 	
if 
( 
request 
== 
null 
||  "
string# )
.) *
IsNullOrWhiteSpace* <
(< =
request= D
.D E
MessageE L
)L M
)M N
{ 
return 

BadRequest !
(! "
$str" <
)< =
;= >
} 
var 
response 
= 
await  
_geminiAIService! 1
.1 2
GetGeminiResponse2 C
(C D
requestD K
.K L
MessageL S
)S T
;T U
return 
Ok 
( 
response 
) 
;  
} 	
} 
}   Ò
[C:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\CertificateController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
{ 
[ 
Route 

(
 
$str 
) 
] 
[ 
ApiController 
] 
public		 

class		 !
CertificateController		 &
:		' (
ControllerBase		) 7
{

 
private 
readonly 
ICertificateService ,
certificateService- ?
;? @
public !
CertificateController $
($ %
ICertificateService% 8
certificateService9 K
)K L
{ 	
this 
. 
certificateService #
=$ %
certificateService& 8
;8 9
} 	
[ 	
HttpGet	 
( 
$str 
) 
] 
public 
ActionResult 
< 
Certificates (
>( )#
GetCertificateByOrderId* A
(A B
stringB H
orderIdI P
)P Q
{ 	
var 
certificate 
= 
certificateService 0
.0 1
GetCertByOrderId1 A
(A B
orderIdB I
)I J
;J K
if 
( 
certificate 
== 
null #
)# $
{ 
return 
NotFound 
(  
$"  "
$str" =
{= >
orderId> E
}E F
$strF P
"P Q
)Q R
;R S
} 
return 
certificate 
; 
} 	
} 
} “
WC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\BillingController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
{ 
[ 
ApiController 
] 
[ 
Route 

(
 
$str 
) 
] 
public		 

class		 
BillingController		 "
:		# $
ControllerBase		% 3
{

 
private 
readonly 
IBillingService (
billingService) 7
;7 8
public 
BillingController  
(  !
IBillingService! 0
billingService1 ?
)? @
{ 	
this 
. 
billingService 
=  !
billingService" 0
;0 1
} 	
[ 	
HttpGet	 
( 
$str 
) 
] 
public 
ActionResult 
< 
Billing #
># $
GetBillingByOrderId% 8
(8 9
string9 ?
orderId@ G
)G H
{ 	
return 
billingService !
.! "
GetBillingByOrderId" 5
(5 6
orderId6 =
)= >
;> ?
} 	
[ 	
HttpPost	 
] 
public 
ActionResult 
< 
Billing #
># $
Post% )
() *
[* +
FromBody+ 3
]3 4
Billing5 <
billing= D
)D E
{ 	
var 
lastBill 
= 
billingService )
.) *
GetAllBillings* 8
(8 9
)9 :
.: ;
LastOrDefault; H
(H I
)I J
;J K
string 
numericPartBill "
=# $
new% (
string) /
(/ 0
lastBill0 8
?8 9
.9 :
BillId: @
.@ A
WhereA F
(F G
charG K
.K L
IsDigitL S
)S T
.T U
ToArrayU \
(\ ]
)] ^
)^ _
;_ `
var 

lastBillId 
= 
lastBill %
==& (
null) -
?. /
$num0 1
:2 3
int4 7
.7 8
Parse8 =
(= >
numericPartBill> M
)M N
;N O
string 
	newBillId 
= 
$str %
+& '
(( )

lastBillId) 3
+4 5
$num6 7
)7 8
.8 9
ToString9 A
(A B
$strB G
)G H
;H I
billing!! 
.!! 
BillId!! 
=!! 
	newBillId!! &
;!!& '
billingService## 
.## 

AddBilling## %
(##% &
billing##& -
)##- .
;##. /
return%% 
Ok%% 
(%% 
new%% 
{%% 
message%% #
=%%$ %
$str%%& B
,%%B C
billing%%D K
}%%L M
)%%M N
;%%N O
}&& 	
}'' 
}(( ÿs
TC:\Users\Acer\source\repos\kinoro\Kinoro\Kinoro.Server\Controllers\AuthController.cs
	namespace 	
Kinoro
 
. 
Server 
. 
Controllers #
{ 
[ 
Route 

(
 
$str 
) 
] 
[ 
ApiController 
] 
public		 

class		 
AuthController		 
:		  !
ControllerBase		" 0
{

 
private 
readonly 
IAuthService %
authService& 1
;1 2
private 
readonly 
IEmailService &
emailService' 3
;3 4
private 
readonly "
IPlantingMemberService /!
plantingMemberService0 E
;E F
private 
readonly  
IPlantingTeamService -
plantingTeamService. A
;A B
public 
AuthController 
( 
IAuthService *
authService+ 6
,6 7"
IPlantingMemberService8 N!
plantingMemberServiceO d
,d e 
IPlantingTeamServicef z 
plantingTeamService	{ é
,
é è
IEmailService
ê ù
emailService
û ™
)
™ ´
{ 	
this 
. 
authService 
= 
authService *
;* +
this 
. !
plantingMemberService &
=' (!
plantingMemberService) >
;> ?
this 
. 
plantingTeamService $
=% &
plantingTeamService' :
;: ;
this 
. 
emailService 
= 
emailService  ,
;, -
} 	
[ 	
HttpGet	 
] 
public 
ActionResult 
< 
List  
<  !
Auth! %
>% &
>& '
Get( +
(+ ,
), -
{ 	
return 
authService 
. 
Get "
(" #
)# $
;$ %
} 	
[ 	
HttpGet	 
( 
$str 
) 
] 
public 
ActionResult 
< 
Auth  
>  !
	GetAuthId" +
(+ ,
string, 2
id3 5
)5 6
{   	
var!! 
auth!! 
=!! 
authService!! "
.!!" #
Get!!# &
(!!& '
id!!' )
)!!) *
;!!* +
if## 
(## 
auth## 
==## 
null## 
)## 
{$$ 
return%% 
NotFound%% 
(%%  
$"%%  "
$str%%" 1
{%%1 2
id%%2 4
}%%4 5
$str%%5 ?
"%%? @
)%%@ A
;%%A B
}&& 
return(( 
auth(( 
;(( 
})) 	
[++ 	
HttpPost++	 
(++ 
$str++ 
)++ 
]++ 
public,, 
ActionResult,, 
<,, 
Auth,,  
>,,  !"
GetUserByEmailPassword,," 8
(,,8 9
[,,9 :
FromBody,,: B
],,B C
Auth,,D H
auths,,I N
),,N O
{-- 	
var.. 
auth.. 
=.. 
authService.. "
..." #

GetByEmail..# -
(..- .
auths... 3
...3 4
Email..4 9
)..9 :
;..: ;
if00 
(00 
auth00 
==00 
null00 
)00 
{11 
return22 
Unauthorized22 #
(22# $
new22$ '
{22( )
message22* 1
=222 3
$str224 ^
}22_ `
)22` a
;22a b
}33 
else44 
if44 
(44 
auth44 
.44 
Password44 "
!=44# %
auths44& +
.44+ ,
Password44, 4
)444 5
{55 
return66 
Unauthorized66 #
(66# $
new66$ '
{66( )
message66* 1
=662 3
$str664 I
}66J K
)66K L
;66L M
}77 
Auth99 
response99 
=99 
new99 
Auth99  $
{:: 
UserId;; 
=;; 
auth;; 
.;; 
UserId;; $
,;;$ %
Role<< 
=<< 
auth<< 
.<< 
Role<<  
,<<  !
}== 
;== 
return?? 
Ok?? 
(?? 
new?? 
{?? 
message?? #
=??$ %
$str??& B
,??C D
response??E M
}??M N
)??N O
;??O P
}@@ 	
[BB 	
HttpPostBB	 
(BB 
$strBB 
)BB 
]BB 
publicCC 
ActionResultCC 
<CC 
AuthCC  
>CC  !
GetUserByEmailCC" 0
(CC0 1
[CC1 2
FromBodyCC2 :
]CC: ;
AuthCC< @
authsCCA F
)CCF G
{DD 	
varEE 
authEE 
=EE 
authServiceEE "
.EE" #

GetByEmailEE# -
(EE- .
authsEE. 3
.EE3 4
EmailEE4 9
)EE9 :
;EE: ;
stringGG 
subjectGG 
=GG 
$strGG .
;GG. /
stringHH 
bodyHH 
=HH 
$str	HH à
;
HHà â
ifJJ 
(JJ 
authJJ 
==JJ 
nullJJ 
)JJ 
{KK 
returnLL 
NotFoundLL 
(LL  
newLL  #
{LL$ %
messageLL& -
=LL. /
$strLL0 A
}LLB C
)LLC D
;LLD E
}MM 
emailServiceOO 
.OO 
	EmailUserOO "
(OO" #
authOO# '
.OO' (
EmailOO( -
,OO- .
subjectOO/ 6
,OO6 7
bodyOO8 <
)OO< =
;OO= >
returnQQ 
OkQQ 
(QQ 
newQQ 
{QQ 
messageQQ #
=QQ$ %
$strQQ& <
}QQ= >
)QQ> ?
;QQ? @
}RR 	
[TT 	
HttpPostTT	 
]TT 
publicUU 
ActionResultUU 
<UU 
AuthUU  
>UU  !
PostUU" &
(UU& '
[UU' (
FromBodyUU( 0
]UU0 1
AuthUU2 6
authUU7 ;
)UU; <
{VV 	
varWW 
existingAuthsWW 
=WW 
authServiceWW  +
.WW+ ,
GetWW, /
(WW/ 0
)WW0 1
;WW1 2
foreachYY 
(YY 
varYY 
currentUserYY $
inYY% '
existingAuthsYY( 5
)YY5 6
{YY6 7
ifZZ 
(ZZ 
currentUserZZ 
.ZZ  
UsernameZZ  (
==ZZ) +
authZZ, 0
.ZZ0 1
UsernameZZ1 9
)ZZ9 :
return[[ 
Conflict[[ #
([[# $
new[[$ '
{[[( )
message[[* 1
=[[2 3
$str[[4 N
}[[O P
)[[P Q
;[[Q R
if\\ 
(\\ 
currentUser\\ 
.\\  
Email\\  %
==\\& (
auth\\) -
.\\- .
Email\\. 3
)\\3 4
return]] 
Conflict]] #
(]]# $
new]]$ '
{]]( )
message]]* 1
=]]2 3
$str]]4 K
}]]L M
)]]M N
;]]N O
}^^ 
varaa 
lastAuthaa 
=aa 
authServiceaa &
.aa& '
Getaa' *
(aa* +
)aa+ ,
.aa, -
LastOrDefaultaa- :
(aa: ;
)aa; <
;aa< =
stringbb 
numericPartbb 
=bb  
newbb! $
stringbb% +
(bb+ ,
lastAuthbb, 4
?bb4 5
.bb5 6
UserIdbb6 <
.bb< =
Wherebb= B
(bbB C
charbbC G
.bbG H
IsDigitbbH O
)bbO P
.bbP Q
ToArraybbQ X
(bbX Y
)bbY Z
)bbZ [
;bb[ \
varcc 
lastIdcc 
=cc 
lastAuthcc !
==cc" $
nullcc% )
?cc* +
$numcc, -
:cc. /
intcc0 3
.cc3 4
Parsecc4 9
(cc9 :
numericPartcc: E
)ccE F
;ccF G
stringdd 
newIddd 
=dd 
$strdd  
+dd! "
(dd# $
lastIddd$ *
+dd+ ,
$numdd- .
)dd. /
.dd/ 0
ToStringdd0 8
(dd8 9
$strdd9 >
)dd> ?
;dd? @
authff 
.ff 
UserIdff 
=ff 
newIdff 
;ff  
authServicehh 
.hh 
Createhh 
(hh 
authhh #
)hh# $
;hh$ %
returnjj 
Okjj 
(jj 
newjj 
{jj 
messagejj #
=jj$ %
$strjj& A
}jjB C
)jjC D
;jjD E
}kk 	
[mm 	
HttpPutmm	 
(mm 
$strmm 
)mm 
]mm 
publicnn 
ActionResultnn 
Putnn 
(nn  
stringnn  &
idnn' )
,nn) *
[nn+ ,
FromBodynn, 4
]nn4 5
Authnn6 :
authnn; ?
)nn? @
{oo 	
varpp 
existingAuthpp 
=pp 
authServicepp *
.pp* +
Getpp+ .
(pp. /
idpp/ 1
)pp1 2
;pp2 3
ifrr 
(rr 
existingAuthrr 
==rr 
nullrr  $
)rr$ %
{ss 
returntt 
NotFoundtt 
(tt  
$"tt  "
$strtt" 1
{tt1 2
idtt2 4
}tt4 5
$strtt5 ?
"tt? @
)tt@ A
;ttA B
}uu 
authServiceww 
.ww 
Updateww 
(ww 
idww !
,ww! "
authww# '
)ww' (
;ww( )
returnyy 
	NoContentyy 
(yy 
)yy 
;yy 
}zz 	
[|| 	
	HttpPatch||	 
(|| 
$str|| 
)|| 
]|| 
public}} 
ActionResult}} 
Patch}} !
(}}! "
string}}" (
userId}}) /
,}}/ 0
[}}1 2
FromBody}}2 :
]}}: ;
Auth}}< @
auth}}A E
,}}E F
[}}G H
	FromQuery}}H Q
]}}Q R
string}}S Y
memberId}}Z b
,}}b c
[}}d e
	FromQuery}}e n
]}}n o
string}}p v
teamId}}w }
)}}} ~
{~~ 	
var 
existingAuth 
= 
authService *
.* +
Get+ .
(. /
userId/ 5
)5 6
;6 7
if
ÅÅ 
(
ÅÅ 
existingAuth
ÅÅ 
==
ÅÅ 
null
ÅÅ  $
)
ÅÅ$ %
{
ÇÇ 
return
ÉÉ 
NotFound
ÉÉ 
(
ÉÉ  
$"
ÉÉ  "
$str
ÉÉ" 1
{
ÉÉ1 2
userId
ÉÉ2 8
}
ÉÉ8 9
$str
ÉÉ9 C
"
ÉÉC D
)
ÉÉD E
;
ÉÉE F
}
ÑÑ 
authService
ÜÜ 
.
ÜÜ 
Update
ÜÜ 
(
ÜÜ 
userId
ÜÜ %
,
ÜÜ% &
auth
ÜÜ' +
)
ÜÜ+ ,
;
ÜÜ, -
var
ââ 

latestAuth
ââ 
=
ââ 
authService
ââ (
.
ââ( )
Get
ââ) ,
(
ââ, -
userId
ââ- 3
)
ââ3 4
;
ââ4 5
var
åå 
plantingMember
åå 
=
åå  #
plantingMemberService
åå! 6
.
åå6 7
GetPlantingMember
åå7 H
(
ååH I
memberId
ååI Q
)
ååQ R
;
ååR S
plantingMember
çç 
.
çç 
User
çç 
=
çç  !

latestAuth
çç" ,
;
çç, -#
plantingMemberService
éé !
.
éé! ""
UpdatePlantingMember
éé" 6
(
éé6 7
memberId
éé7 ?
,
éé? @
plantingMember
ééA O
)
ééO P
;
ééP Q
var
ëë 
plantingTeam
ëë 
=
ëë !
plantingTeamService
ëë 2
.
ëë2 3
GetPlantingTeam
ëë3 B
(
ëëB C
teamId
ëëC I
)
ëëI J
;
ëëJ K
foreach
îî 
(
îî 
var
îî 
member
îî 
in
îî  "
plantingTeam
îî# /
.
îî/ 0
PlantingMember
îî0 >
)
îî> ?
{
ïï 
if
ññ 
(
ññ 
member
ññ 
.
ññ 
MemberId
ññ #
==
ññ$ &
memberId
ññ' /
)
ññ/ 0
{
óó 
member
òò 
.
òò 
User
òò 
=
òò  !

latestAuth
òò" ,
;
òò, -
}
ôô 
}
öö !
plantingTeamService
õõ 
.
õõ   
UpdatePlantingTeam
õõ  2
(
õõ2 3
teamId
õõ3 9
,
õõ9 :
plantingTeam
õõ; G
)
õõG H
;
õõH I
return
ùù 
	NoContent
ùù 
(
ùù 
)
ùù 
;
ùù 
}
ûû 	
[
†† 	

HttpDelete
††	 
(
†† 
$str
†† 
)
†† 
]
†† 
public
°° 
ActionResult
°° 
Delete
°° "
(
°°" #
string
°°# )
id
°°* ,
)
°°, -
{
¢¢ 	
var
££ 
auth
££ 
=
££ 
authService
££ "
.
££" #
Get
££# &
(
££& '
id
££' )
)
££) *
;
££* +
if
•• 
(
•• 
auth
•• 
==
•• 
null
•• 
)
•• 
{
¶¶ 
return
ßß 
NotFound
ßß 
(
ßß  
$"
ßß  "
$str
ßß" 1
{
ßß1 2
id
ßß2 4
}
ßß4 5
$str
ßß5 ?
"
ßß? @
)
ßß@ A
;
ßßA B
}
®® 
authService
™™ 
.
™™ 
Remove
™™ 
(
™™ 
id
™™ !
)
™™! "
;
™™" #
return
¨¨ 
	NoContent
¨¨ 
(
¨¨ 
)
¨¨ 
;
¨¨ 
}
≠≠ 	
}
ÆÆ 
}ØØ 
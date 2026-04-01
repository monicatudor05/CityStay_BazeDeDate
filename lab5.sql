/* sa se afiseze lista participantilor insscrisi la turenee organizate de organizatori 
- a caror denumire incepe cu FIDE
- a caror denumire are pe a doua si a treia pozitie ID*/

select id_organizator
  from organizator
 where upper(nume) like 'FIDE%';

select id_organizator
  from organizator
 where upper(nume) like '_ID%';

select id_organizator
  from organizator
 where substr(
   upper(nume),
   2,
   2
) = 'ID'; /*lungime subsir*/

select j.nume,
       j.titlu
  from jucator j
  join participa p
on j.id_jucator = p.id_jucator
  join turneu t
on p.id_turneu = t.id_turneu
 where id_organizator in (
   select id_organizator
     from organizator
    where upper(nume) like 'FIDE%'
);


select *
  from partida;

select id_jucator_alb,
       id_jucator_negru,
       case rezultat
          when '1-0' then
             ja.nume
          when '0-1' then
             jn.nume
          else
             ja.nume
             || '-'
             || jn.nume
       end "rezultat partida"
  from partida p
  join jucator ja
on ja.id_jucator = p.id_jucator_alb
  join jucator jn
on jn.id_jucator = p.id_jucator_negru;

--sa sse afissseze pt fiecare turneu cati jucatori Grandmaster International, Master si Master au participat.
--considerati titlul in functie de elo, ignorand coloaana titlu.
--2600 - 2699 Grandmaster International 
-- > 2700 Grandmster
-- <2600 Master

select id_jucator, nume
    case when coeficient_elo >=2700 then 'Grandmaster International'
            when coeficient_elo > 2650 then 'Grandmaster'
            else 'Master' end titlu
from jucator;

select t.id_turneu, t.denumire, p.id_jucator
from jucator j join participa p on j.id_jucator = p.id_jucator
                join turneu t on p.id_turneu = t.id_turneu
group by t.id_turneu, t.denumire;





create table payment_hash
(
  payment_id      number(30) not null,
  from_client_id  number(30) not null,
  to_client_id       number(30) not null,
  status_id       varchar2(10 char) not null,
  payment_date  date not null,
  summa         number(20,2)
)
partition by hash (payment_id)
partitions 2;


insert into payment_hash values (1,123,444,'CANCELED',date'2020-05-15',50);
insert into payment_hash values (2,123,444,'CANCELED',date'2020-05-15',150);
insert into payment_hash values (3,123,444,'CANCELED',date'2020-05-15',1050);
insert into payment_hash values (4,123,444,'ERROR',date'2020-05-15',50);
insert into payment_hash values (5,123,444,'ERROR',date'2020-05-15',150);
insert into payment_hash values (6,123,444,'ERROR',date'2020-05-15',1050);
commit;

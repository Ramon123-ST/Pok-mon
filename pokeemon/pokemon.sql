create database banco_pokeemon;
use banco_pokeemon;

create table treinador_base (
    id_treinador int primary key auto_increment not null,
    nome varchar(100),
    idade int,
    aparencia varchar(100),
    gostos varchar(100)
);

insert into treinador_base
(nome, idade, aparencia, gostos) values
("christian", 18, "pardo de cabelo preto e olhos castanhos", "gosta de comer açaí"),
("rival", 19, "pardo de cabelo preto e olhos castanhos", "gosta de comer bolo de cenoura");

describe  treinador_base; 
select * from  treinador_base; 


create table base (
    id_base int primary key auto_increment not null,
    localizacao varchar(100),
    capacidade int,
    id_treinador int,
    constraint fk_base_treinador foreign key (id_treinador) references treinador_base(id_treinador)
);

describe base; 
select * from base; 


insert into base
(localizacao, capacidade, id_treinador) values
("kalos", 24, 1);


create table pokemon (
    id_pokemon int primary key auto_increment not null,
    nome varchar(100),
    forma varchar(100),
    tipo1 varchar(100),
    tipo2 varchar(100),
    hp int,
    ataque int,
    defesa int,
    ataque_especial int,
    defesa_especial int,
    agilidade int,
    geracao varchar(100),
    status_pokemon varchar(100),
    id_treinador int,
    id_base int,
    constraint fk_pokemon_treinador foreign key (id_treinador) references treinador_base(id_treinador),
    constraint fk_pokemon_base foreign key (id_base) references base(id_base)
);

describe  pokemon; 
select * from  pokemon; 


insert into pokemon
(nome, forma, tipo1, tipo2, hp, ataque, defesa, ataque_especial, defesa_especial, agilidade, geracao, status_pokemon)
values
("torterra","padrao","planta","terrestre",95,109,105,75,85,56,"4","vivo"),
("infernape","padrao","fogo","lutador",76,104,71,104,71,108,"4","vivo"),
("feraligatr","padrao","agua","nenhum",85,105,100,79,83,78,"2","vivo"),
("galvantula","padrao","inseto","eletrico",70,77,60,97,60,108,"5","vivo"),
("metagross","padrao","aco","psiquico",80,135,130,95,90,70,"3","vivo"),
("haxorus","padrao","dragao","nenhum",76,147,90,60,70,97,"5","vivo"),
("noivern","padrao","voador","dragao",85,70,80,97,80,123,"6","vivo"),
("primarina","padrao","agua","fada",80,74,74,126,116,60,"7","vivo"),
("aegislash","padrao","aco","fantasma",60,50,150,50,150,60,"6","vivo"),
("lycanroc","forma diurna","pedra","nenhum",75,115,65,55,65,112,"7","vivo"),
("corviknight","padrao","voador","aco",98,87,105,53,85,67,"8","vivo"),
("dragalge","padrao","veneno","dragao",65,75,90,97,123,44,"6","vivo");



  /* time christian*/
insert into pokemon
(nome, forma, tipo1, tipo2, hp, ataque, defesa, ataque_especial, defesa_especial, agilidade, geracao, status_pokemon, id_treinador, id_base)
values
("blaziken","padrao","fogo","lutador",80,120,70,110,70,80,"3","vivo",1,1),
("salamence","padrao","dragao","voador",95,135,80,110,80,100,"3","vivo",1,1),
("swampert","padrao","agua","terrestre",100,110,90,85,90,60,"3","vivo",1,1),
("zoroark","padrao","sombrio","nenhum",60,105,60,120,60,105,"5","vivo",1,1),
("goodra","padrao","dragao","nenhum",90,100,70,110,150,80,"6","vivo",1,1),
("houndoom","mega","fogo","sombrio",75,90,90,140,90,115,"2","vivo",1,1);



  /*time rival*/
insert into pokemon
(nome, forma, tipo1, tipo2, hp, ataque, defesa, ataque_especial, defesa_especial, agilidade, geracao, status_pokemon)
values
("bulbasaur","padrao","planta","venenoso",45,49,49,65,65,45,"1","vivo"),
("lanturn","padrao","agua","eletrico",125,58,58,76,76,67,"2","vivo"),
("ludicolo","padrao","agua","planta",80,70,70,90,100,70,"3","vivo"),
("chandelure","padrao","fantasma","fogo",60,55,90,145,90,80,"5","vivo"),
("decidueye","padrao","planta","fantasma",78,107,75,100,100,70,"7","vivo"),
("ninetales","alola","gelo","fada",73,67,75,81,100,109,"7","vivo");

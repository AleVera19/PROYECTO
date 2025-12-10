create database electronicos;
use electronicos;
 
create table aparatos(
id_codigo varchar (10)not null primary key,
descripcion varchar (20)not null
);
create table component_aparatos(
id_codigo varchar (10)not null,
fk_componentes varchar (30)not null,
primary key (id_codigo,fk_componentes)
);
create table componentes(
id_componente varchar (10)not null primary key,
componentes varchar (30)not null,
especificacion varchar (30)not null,
fabricante varchar (10)not null
); 
create table fabricante(
id_fabricante varchar (10)not null,
nombre_fabricante varchar (50)not null,
domicilio varchar (60)not null,
rfc varchar (20)not null,
produccion int not null,
fk_id_componente varchar (10)not null,
primary key(id_fabricante,fk_id_componente)
);
create table com_apa(
id_codigo varchar (10)not null,
id_componente varchar (10)not null,
primary key (id_codigo,id_componente)
);
select*from com_apa
;
insert into aparatos(id_codigo,descripcion)
Values ('TE01','Telefono inteligente');
insert into aparatos(id_codigo,descripcion)
Values('TE02','Telefono inteligente');
insert into aparatos(id_codigo,descripcion)
Values('TE03','Telefono inteligente');
insert into aparatos(id_codigo,descripcion)
Values('TE04','Telefono inteligente');
insert into aparatos(id_codigo,descripcion)
Values('TE05','Telefono inteligente');
insert into aparatos(id_codigo,descripcion)
Values('TA01','Tablet inteligente');
insert into aparatos(id_codigo,descripcion)
Values('TA02','Tablet inteligente');
insert into aparatos(id_codigo,descripcion)
Values('TA03','Tablet inteligente');
insert into aparatos(id_codigo,descripcion)
Values('TA04','Tablet inteligente');
insert into aparatos(id_codigo,descripcion)
Values('TA05','Tablet inteligente');
select*from component_aparatos;
 
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TE01','conectores');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TE01','camara frontal');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TE01','bateria');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TE02','camara frontal');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TE02','procesador');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TE03','camara posterior');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TE03','altavoces');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TE04','procesador');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TE05','botones');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TA01','placa base');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TA02','camara frontal');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TA02','bateria');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TA02','microfono');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TA02','botones');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TA03','sistema operativo');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TA03','pantalla');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TA03','botones');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TA04','altavoces');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TA05','microfono');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TA05','placa base');
insert into component_aparatos(id_codigo,fk_componentes)
Values ('TA05','camara frontal')
;
select*from component_aparatos
;
insert into componentes(id_componente,componentes,especificacion,fabricante)
Values ('C01','conector','conector tipo c','PT01');
insert into componentes(id_componente,componentes,especificacion,fabricante)
Values ('CA01','camara frontal','lente de camara frontales','OR01');
insert into componentes(id_componente,componentes,especificacion,fabricante)
Values ('BA01','bateria','bateria 1100w','AV01');
insert into componentes(id_componente,componentes,especificacion,fabricante)
Values ('P01','pantalla','pantalla oled','BO01');
insert into componentes(id_componente,componentes,especificacion,fabricante)
Values ('BT01','botones','botones de encendido','SA01');
insert into componentes(id_componente,componentes,especificacion,fabricante)
Values ('MI01','microfono','microfonos','FU01');
insert into componentes(id_componente,componentes,especificacion,fabricante)
Values ('AL01','altavoces','bocinas','DR01');
insert into componentes(id_componente,componentes,especificacion,fabricante)
Values ('PL01','placa base','placa de acero','CL01');
insert into componentes(id_componente,componentes,especificacion,fabricante)
Values ('SP01','sistema operativo','sistema version 8.14','JZZ01');
insert into componentes(id_componente,componentes,especificacion,fabricante)
Values ('CP01','camara posterior','frente de camara trasera','BUT01')
;
select*from componentes
;
insert into fabricante(id_fabricante,nombre_fabricante,domicilio,rfc,produccion,fk_id_componente)
Values ('PT01','patito company','calle lerma york,colonia las flores','TEC890501A12','10000','C01');
insert into fabricante(id_fabricante,nombre_fabricante,domicilio,rfc,produccion,fk_id_componente)
Values ('OR01','oscorp','calle 57 oeste,centro de Manhatlan','GLO921215K98','126851','CA01');
insert into fabricante(id_fabricante,nombre_fabricante,domicilio,rfc,produccion,fk_id_componente)
Values ('AV01','apex vision','calle jacarandas 248,colonia miramar','SIT050630P3R','845532','BA01');
insert into fabricante(id_fabricante,nombre_fabricante,domicilio,rfc,produccion,fk_id_componente)
Values ('AN01','avon','avenida del sol 103-b fracc.Los cedros','ALM010411QW8','414626','PR01');
insert into fabricante(id_fabricante,nombre_fabricante,domicilio,rfc,produccion,fk_id_componente)
Values ('BO01','barrilito','calle rio verde 56 colo las palmas','CON970903T5B','110689','P01');
insert into fabricante(id_fabricante,nombre_fabricante,domicilio,rfc,produccion,fk_id_componente)
Values ('SA01','sinergia','boulevard encino 742 colo vista hermosa','ENV120228L9C','778246','BT01');
insert into fabricante(id_fabricante,nombre_fabricante,domicilio,rfc,produccion,fk_id_componente)
Values ('FU01','funky pop','callejon del faro 12 centro historico','BIO080715MZ4','100000','MI01');
insert into fabricante(id_fabricante,nombre_fabricante,domicilio,rfc,produccion,fk_id_componente)
Values ('DR01','diri','privada magnolia 18 col jardines del lago','ELE940921C7X','59560','AL01');
insert into fabricante(id_fabricante,nombre_fabricante,domicilio,rfc,produccion,fk_id_componente)
Values ('CL01','colt','calle loma alta 399 col san angel','FIN110102R3M','40000','PL01');
insert into fabricante(id_fabricante,nombre_fabricante,domicilio,rfc,produccion,fk_id_componente)
Values ('JZZ01','jazztel','avenida horizonte 220 col altavista','MED060503ZP1','700000','SP01');
insert into fabricante(id_fabricante,nombre_fabricante,domicilio,rfc,produccion,fk_id_componente)
Values ('BUT01','equestria girls','calle pino azul 87 col el roble','AGR990826D2Q','546000','CP01');
 
insert into com_apa(id_codigo,id_componente)
Values ('TE01','CO1');
insert into com_apa(id_codigo,id_componente)
Values ('TE01','CA01');
insert into com_apa(id_codigo,id_componente)
Values ('TE01','BA01');
insert into com_apa(id_codigo,id_componente)
Values ('TE02','PR01');
insert into com_apa(id_codigo,id_componente)
Values ('TE02','PO1');
insert into com_apa(id_codigo,id_componente)
Values ('TE03','BOO1');
insert into com_apa(id_codigo,id_componente)
Values ('TE03','MI01');
insert into com_apa(id_codigo,id_componente)
Values ('TE04','AL01');
insert into com_apa(id_codigo,id_componente)
Values ('TE05','PL01');
insert into com_apa(id_codigo,id_componente)
Values ('TA01','SP01');
insert into com_apa(id_codigo,id_componente)
Values ('TA02','CP01');
insert into com_apa(id_codigo,id_componente)
Values ('TA02','P01');
insert into com_apa(id_codigo,id_componente)
Values ('TA02','BO01');
insert into com_apa(id_codigo,id_componente)
Values ('TA02','MI01');
insert into com_apa(id_codigo,id_componente)
Values ('TA03','AL01');
insert into com_apa(id_codigo,id_componente)
Values ('TA03','C01');
insert into com_apa(id_codigo,id_componente)
Values ('TA03','CA01');
insert into com_apa(id_codigo,id_componente)
Values ('TA04','BA01');
insert into com_apa(id_codigo,id_componente)
Values ('TA05','PR01');
insert into com_apa(id_codigo,id_componente)
Values ('TA05','BO01');
insert into comp_apa(id_codigo,id_componente)
Values ('TA05','CP01');
select*from com_apa;
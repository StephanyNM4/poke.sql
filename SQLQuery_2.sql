create table pokequeue.[statuses](
    id int IDENTITY(1,1) PRIMARY KEY,
    [description] VARCHAR(255) NOT NULL
);

insert into pokequeue.[statuses] ([description]) VALUES 
('sent'), ('inprogress'), ('completed'), ('failed');

select * from pokequeue.[statuses];

create table pokequeue.[requests](
    id int IDENTITY(1,1) PRIMARY KEY,
    [type] VARCHAR(255) NOT NULL,
    id_status int NOT NULL,
    [url] VARCHAR(1000) NOT NULL,
    created datetime default GETDATE(),
    updated datetime default GETDATE(),
    FOREIGN KEY (id_status) REFERENCES pokequeue.[statuses](id)
);


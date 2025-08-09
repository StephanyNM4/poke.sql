alter PROCEDURE pokequeue.create_poke_requests(
    @type NVARCHAR(255),
    @SampleSize INT
)
AS

SET NOCOUNT ON;

insert into pokequeue.requests(
    [type],
    [url],
    id_status,
    SampleSize
) 
values (
    @type, 
    '', 
    (select id from pokequeue.statuses where description = 'sent'),
    @SampleSize
)

select max(id) as id from pokequeue.requests;


exec pokequeue.create_poke_requests 'fire'
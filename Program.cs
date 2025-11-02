using System.Text.Json;

var builder = WebApplication.CreateBuilder(args);
builder.WebHost.UseUrls("http://0.0.0.0:80");


builder.Services.AddHttpClient();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

var app = builder.Build();

app.UseSwagger(c =>
{
    c.RouteTemplate = "swagger/{documentName}/swagger.json";
});

app.UseSwaggerUI(c =>
{
    c.SwaggerEndpoint("/swagger/v1/swagger.json", "OmdbMinimalApi v1");
    c.RoutePrefix = "swagger";
});

app.MapGet("/filme/{titulo}", async (string titulo, IHttpClientFactory clientFactory, IConfiguration config) =>
{
    var apiKey = config["Omdb:ApiKey"];
    var client = clientFactory.CreateClient();
    var response = await client.GetAsync($"https://www.omdbapi.com/?apikey={apiKey}&t={titulo}");

    if (!response.IsSuccessStatusCode)
        return Results.Problem("Erro ao consultar OMDb.");

    var json = await response.Content.ReadAsStringAsync();
    var filme = JsonSerializer.Deserialize<FilmeDto>(json);

    return filme?.Title is null
        ? Results.NotFound("Filme não encontrado.")
        : Results.Ok(filme);
});

app.Run();

record FilmeDto(
    string Title,
    string Year,
    string Genre,
    string Director,
    string Plot,
    string Poster
);
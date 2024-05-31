using ChatAIze.GenerativeCS.Constants;
using ChatAIze.GenerativeCS.Extensions;
using ChatAIze.GenerativeCS.Options.Gemini;
using Kinoro.Server.Model.DatabaseSettings;
using Kinoro.Server.Service;
using Kinoro.Server.Service.AzureBlob;
using Kinoro.Server.Service.GeminiAI;
using Microsoft.Extensions.Options;
using MongoDB.Driver;
using Stripe;
using MongoDatabaseSettings = Kinoro.Server.Model.DatabaseSettings.MongoDatabaseSettings;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
builder.Services.Configure<StudentStoreDatabaseSettings>(builder.Configuration.GetSection(nameof(StudentStoreDatabaseSettings)));
builder.Services.AddSingleton<IStudentStoreDatabaseSettings>(sp => sp.GetRequiredService<IOptions<StudentStoreDatabaseSettings>>().Value);
builder.Services.AddSingleton<IMongoClient>(s => new MongoClient(builder.Configuration.GetValue<string>("StudentStoreDatabaseSettings:ConnectionString")));
builder.Services.AddScoped<IStudentService, StudentService>();

builder.Services.Configure<MongoDatabaseSettings>(builder.Configuration.GetSection("MongoDatabaseSettings"));
builder.Services.AddSingleton<IMongoDatabaseSettings>(sp => sp.GetRequiredService<IOptions<MongoDatabaseSettings>>().Value);
builder.Services.AddSingleton<IMongoClient>(s => new MongoClient(builder.Configuration.GetValue<string>("MongoDatabaseSettings:ConnectionString")));

builder.Services.Configure<AuthCollectionSettings>(builder.Configuration.GetSection(nameof(AuthCollectionSettings)));
builder.Services.AddSingleton<IAuthCollectionSettings>(sp => sp.GetRequiredService<IOptions<AuthCollectionSettings>>().Value);
builder.Services.AddScoped<IAuthService, AuthService>();

builder.Services.Configure<OrganizationCollectionSettings>(builder.Configuration.GetSection(nameof(OrganizationCollectionSettings)));
builder.Services.AddSingleton<IOrganizationCollectionSettings>(sp => sp.GetRequiredService<IOptions<OrganizationCollectionSettings>>().Value);
builder.Services.AddScoped<IOrganizationService, OrganizationService>();

builder.Services.Configure<PlantingMemberCollectionSettings>(builder.Configuration.GetSection(nameof(PlantingMemberCollectionSettings)));
builder.Services.AddSingleton<IPlantingMemberCollectionSettings>(sp => sp.GetRequiredService<IOptions<PlantingMemberCollectionSettings>>().Value);
builder.Services.AddScoped<IPlantingMemberService, PlantingMemberService>();

builder.Services.Configure<PlantingTeamCollectionSettings>(builder.Configuration.GetSection(nameof(PlantingTeamCollectionSettings)));
builder.Services.AddSingleton<IPlantingTeamCollectionSettings>(sp => sp.GetRequiredService<IOptions<PlantingTeamCollectionSettings>>().Value);
builder.Services.AddScoped<IPlantingTeamService, PlantingTeamService>();

builder.Services.Configure<PackageCollectionSettings>(builder.Configuration.GetSection(nameof(PackageCollectionSettings)));
builder.Services.AddSingleton<IPackageCollectionSettings>(sp => sp.GetRequiredService<IOptions<PackageCollectionSettings>>().Value);
builder.Services.AddScoped<IPackageService, PackageService>();

builder.Services.Configure<OrderCollectionSettings>(builder.Configuration.GetSection(nameof(OrderCollectionSettings)));
builder.Services.AddSingleton<IOrderCollectionSettings>(sp => sp.GetRequiredService<IOptions<OrderCollectionSettings>>().Value);
builder.Services.AddScoped<IOrderService, OrderService>();

builder.Services.Configure<CustomerCollectionSettings>(builder.Configuration.GetSection(nameof(CustomerCollectionSettings)));
builder.Services.AddSingleton<ICustomerCollectionSettings>(sp => sp.GetRequiredService<IOptions<CustomerCollectionSettings>>().Value);
builder.Services.AddScoped<ICustomerService, Kinoro.Server.Service.CustomerService>();

builder.Services.Configure<BillingCollectionSettings>(builder.Configuration.GetSection(nameof(BillingCollectionSettings)));
builder.Services.AddSingleton<IBillingCollectionSettings>(sp => sp.GetRequiredService<IOptions<BillingCollectionSettings>>().Value);
builder.Services.AddScoped<IBillingService, BillingService>();

builder.Services.Configure<CoordinateCollectionSettings>(builder.Configuration.GetSection(nameof(CoordinateCollectionSettings)));
builder.Services.AddSingleton<ICoordinateCollectionSettings>(sp => sp.GetRequiredService<IOptions<CoordinateCollectionSettings>>().Value);
builder.Services.AddScoped<ICoordinateService, CoordinateService>();

builder.Services.Configure<CertificatesCollectionSettings>(builder.Configuration.GetSection(nameof(CertificatesCollectionSettings)));
builder.Services.AddSingleton<ICertificatesCollectionSettings>(sp => sp.GetRequiredService<IOptions<CertificatesCollectionSettings>>().Value);
builder.Services.AddScoped<ICertificateService, CertificateService>();

builder.Services.Configure<RefundCollectionSettings>(builder.Configuration.GetSection(nameof(RefundCollectionSettings)));
builder.Services.AddSingleton<IRefundCollectionSettings>(sp => sp.GetRequiredService<IOptions<RefundCollectionSettings>>().Value);
builder.Services.AddScoped<IRefundService, Kinoro.Server.Service.RefundService>();

// Register BlobService
builder.Services.AddSingleton<IBlobService, BlobService>(sp =>
{
    var configuration = sp.GetRequiredService<IConfiguration>();
    var connectionString = configuration.GetValue<string>("AzureStorage:ConnectionString");
    var containerName = configuration.GetValue<string>("AzureStorage:ContainerName");
    return new BlobService(connectionString, containerName);
});

builder.Services.AddScoped<IEmailService, EmailService>();

//GeminiAI service
builder.Services.AddScoped<IGeminiAIService, GeminiAIService>();
builder.Services.AddGeminiClient(configure =>
{
    configure.ApiKey = builder.Configuration["GeminiAI:ApiKey"];
    configure.DefaultCompletionOptions = new ChatCompletionOptions()
    {
        Model = ChatCompletionModels.Gemini.Gemini15Pro,
    };
});

//Stripe
StripeConfiguration.ApiKey = builder.Configuration.GetSection("Stripe:SecretKey").Get<string>();

//add cors
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowSpecificOrigin",
               builder =>
               {
            builder.WithOrigins("http://localhost:5173")
                .AllowAnyMethod()
                .AllowAnyHeader()
                .AllowCredentials();
        });
});

builder.Services.AddControllers();
// Learn more about configuring Swagger/OpenAPI at https://aka.ms/aspnetcore/swashbuckle
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

var app = builder.Build();

app.UseDefaultFiles();
app.UseStaticFiles();

// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();

app.UseCors(app => app
    .AllowAnyOrigin()
       .AllowAnyMethod()
          .AllowAnyHeader());

app.UseAuthorization();

app.MapControllers();

app.MapFallbackToFile("/index.html");

app.Run();

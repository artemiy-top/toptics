using System.IO;
using System.Linq;
using System.Net.Http;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc.Formatters;

public class HomeModule : ICarterModule
{
    public void AddRoutes(IEndpointRouteBuilder app) {
        app.MapGet("/styles.css", () => {
            return Results.Text(File.ReadAllText("./styles.css"), "text/css");
        });
        app.MapGet("/", () => {
            return Results.Redirect("/category/1");
        });
        app.MapGet("/category", () => {
            return Results.Redirect("/category/1");
        });
        app.MapGet("/category/{categorId}", (int categorId) => {
            var indexHtml = File.ReadAllText("./index.html");
            var productHtml = File.ReadAllText("./product.html");
            var categoryHtml = File.ReadAllText("./category.html");

            var allProductsHtml = Db.GetProductsByCategoryId(categorId).Select(product =>
            {
                return productHtml
                    .Replace("{id}", product.Id.ToString())
                    .Replace("{image}", product.Image)
                    .Replace("{title}", product.Title)
                    .Replace("{price}", product.Price.ToString());
            });
            var allCategoriesHtml = Db.GetAllCategories().Select(category =>
            {
                return categoryHtml
                    .Replace("{id}", category.Id.ToString())
                    .Replace("{title}", category.Title)
                    .Replace("{isSelected}", category.Id == categorId ? "selected" : "");
            });

            var resultHtml = indexHtml
                .Replace("{categories}", string.Join('\n', allCategoriesHtml))
                .Replace("{products}", string.Join('\n', allProductsHtml));

            return Results.Text(resultHtml, "text/html");
        });
    }
}

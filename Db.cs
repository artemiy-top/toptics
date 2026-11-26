using System.Collections.Generic;
using System.Linq;
using Dapper;
using Npgsql;

public static class Db
{
    private static NpgsqlConnection? _connection = null;
    public static NpgsqlConnection Connection {
        get  {
            if (_connection == null)
            {
                _connection = CreateConnection();
            }
            return _connection;
        }
    }

    public static NpgsqlConnection CreateConnection()
    {
        var connection = new NpgsqlConnection("Host=localhost;Port=7778;Username=postgres;Database=postgres;Password=12345");
        connection.Open();
        return connection;
    }

    public static List<Category> GetAllCategories()
    {
        var categories = Connection.Query<Category>(
            "SELECT * FROM categories ORDER BY id"
        );
        return categories.ToList();
    }

    public static List<Product> GetProductsByCategoryId(int categoryId)
    {
        var products = Connection.Query<Product>(
            "SELECT * FROM products WHERE category_id = @categoryId ORDER BY id",
            new { categoryId }
        );
        return products.ToList();
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Dapper;
using Microsoft.Data.SqlClient;
using SCI_Sales_Domain.Entities;
using SCI_Sales_Domain.Interfaces;
using System.Data;
using Microsoft.Extensions.Configuration;

namespace SCI_Sales_Infrastructure.Repositories
{
    public class ProductRepository : IProductRepository
    {
        private readonly string _connectionString;

        public ProductRepository(IConfiguration configuration)
        {
            _connectionString = configuration.GetConnectionString("DefaultConnection")!;
        }

        public async Task<int> CreateAsync(Product product)
        {
            using var connection = new SqlConnection(_connectionString);

            var parameters = new DynamicParameters();
            parameters.Add("@Name", product.Name);
            parameters.Add("@Description", product.Description);
            parameters.Add("@Price", product.Price);

            return await connection.ExecuteScalarAsync<int>(
                "sp_CreateProduct",
                parameters,
                commandType: CommandType.StoredProcedure);
        }

        public async Task<IEnumerable<Product>> GetAllAsync()
        {
            using var connection = new SqlConnection(_connectionString);

            return await connection.QueryAsync<Product>(
                "sp_GetProducts",
                commandType: CommandType.StoredProcedure);
        }

        public async Task<Product?> GetByIdAsync(int id)
        {
            using var connection = new SqlConnection(_connectionString);

            return await connection.QueryFirstOrDefaultAsync<Product>(
                "sp_GetProductById",
                new { Id = id },
                commandType: CommandType.StoredProcedure);
        }

        public async Task UpdateAsync(Product product)
        {
            using var connection = new SqlConnection(_connectionString);

            var parameters = new
            {
                Id = product.Id,
                Name = product.Name,
                Description = product.Description,
                Price = product.Price
            };

            await connection.ExecuteAsync(
                "sp_UpdateProduct",
                parameters,
                commandType: CommandType.StoredProcedure);
        }

        public async Task DeleteAsync(int id)
        {
            using var connection = new SqlConnection(_connectionString);

            await connection.ExecuteAsync(
                "sp_DeleteProduct",
                new { Id = id },
                commandType: CommandType.StoredProcedure);
        }
    }
}

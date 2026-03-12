using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using SCI_Sales_Domain.Entities;

namespace SCI_Sales_Domain.Interfaces
{
    public interface IProductRepository
    {
        Task<int> CreateAsync(Product product);

        Task<Product?> GetByIdAsync(int id);

        Task<IEnumerable<Product>> GetAllAsync();

        Task UpdateAsync(Product product);

        Task DeleteAsync(int id);
    }
}

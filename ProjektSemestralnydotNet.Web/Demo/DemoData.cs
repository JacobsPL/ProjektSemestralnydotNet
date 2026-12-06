namespace ProjektSemestralnydotNet.Web.Demo;

public sealed class Product(string name, int available, int reserved)
{
    public string Name { get; } = name;
    public int Available { get; set; } = available;
    public int Reserved { get; } = reserved;
}

public sealed record OrderLine(string ProductName, int Quantity);
public sealed record Order(int Id, string Status, IReadOnlyList<OrderLine> Lines);
public sealed class Shipment(int orderId, string status)
{
    public int OrderId { get; } = orderId;
    public string Status { get; set; } = status;
}

public sealed class DemoData
{
    public List<Product> Products { get; } =
    [
        new("Klawiatura", 12, 2),
        new("Mysz", 28, 4),
        new("Monitor", 6, 1)
    ];
    public List<Order> Orders { get; } =
    [
        new(101, "Przyjęte", [new("Klawiatura", 2), new("Mysz", 1)]),
        new(102, "Wysłane", [new("Monitor", 1)])
    ];
    public List<Shipment> Shipments { get; } = [new(102, "W drodze")];
    public OrderLine[] Draft { get; set; } = [];
    public decimal Balance { get; set; }
}

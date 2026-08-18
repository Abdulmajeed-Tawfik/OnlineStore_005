import tkinter as tk
from tkinter import ttk, messagebox
import mysql.connector
from mysql.connector import Error

APP_TITLE = "Online Store Management System - 005"

class OnlineStoreApp(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title(APP_TITLE)
        self.geometry("1250x760")
        self.conn = None
        self.current_query = None
        self.build_ui()

    def build_ui(self):
        top = ttk.LabelFrame(self, text="Database Connection")
        top.pack(fill="x", padx=10, pady=8)

        self.host = tk.StringVar(value="localhost")
        self.user = tk.StringVar(value="root")
        self.password = tk.StringVar(value="")
        self.database = tk.StringVar(value="online_store_005")

        items = [("Host", self.host), ("User", self.user), ("Password", self.password), ("Database", self.database)]
        for i, (label, var) in enumerate(items):
            ttk.Label(top, text=label).grid(row=0, column=i*2, padx=4, pady=5)
            show = "*" if label == "Password" else None
            ttk.Entry(top, textvariable=var, show=show, width=18).grid(row=0, column=i*2+1, padx=4, pady=5)

        ttk.Button(top, text="Connect", command=self.connect_db).grid(row=0, column=8, padx=8)
        ttk.Button(top, text="Refresh", command=self.refresh_current).grid(row=0, column=9, padx=4)

        main = ttk.Frame(self)
        main.pack(fill="both", expand=True, padx=10, pady=5)

        left = ttk.LabelFrame(main, text="Functions")
        left.pack(side="left", fill="y", padx=(0, 8))

        buttons = [
            ("Dashboard", self.show_dashboard),
            ("Products", lambda: self.load_table("products_005")),
            ("Customers", lambda: self.load_table("customers_005")),
            ("Orders", lambda: self.load_table("orders_005")),
            ("Order Details", self.show_order_details),
            ("Payments", lambda: self.load_table("payments_005")),
            ("Inventory", lambda: self.load_table("inventory_005")),
            ("Low-Stock Warnings", lambda: self.load_table("low_stock_warnings_005")),
            ("Cashier Product View", lambda: self.load_table("v_cashier_products_005")),
            ("Sales Statistics View", lambda: self.load_table("v_product_sales_statistics_005")),
            ("Member Discount View", lambda: self.load_table("v_member_discount_products_005")),
            ("Product CRUD", self.open_product_window),
            ("Customer CRUD", self.open_customer_window),
            ("Complete Selected Order", self.complete_selected_order),
        ]
        for text, cmd in buttons:
            ttk.Button(left, text=text, width=24, command=cmd).pack(padx=8, pady=4)

        right = ttk.Frame(main)
        right.pack(side="right", fill="both", expand=True)

        search = ttk.Frame(right)
        search.pack(fill="x", pady=(0,5))
        ttk.Label(search, text="Search:").pack(side="left")
        self.search_text = tk.StringVar()
        ttk.Entry(search, textvariable=self.search_text, width=40).pack(side="left", padx=5)
        ttk.Button(search, text="Search Products", command=self.search_products).pack(side="left", padx=3)
        ttk.Button(search, text="Search Customers", command=self.search_customers).pack(side="left", padx=3)

        grid_frame = ttk.Frame(right)
        grid_frame.pack(fill="both", expand=True)
        self.tree = ttk.Treeview(grid_frame, show="headings")
        self.tree.pack(side="left", fill="both", expand=True)
        yscroll = ttk.Scrollbar(grid_frame, orient="vertical", command=self.tree.yview)
        yscroll.pack(side="right", fill="y")
        self.tree.configure(yscrollcommand=yscroll.set)
        xscroll = ttk.Scrollbar(right, orient="horizontal", command=self.tree.xview)
        xscroll.pack(fill="x")
        self.tree.configure(xscrollcommand=xscroll.set)

        self.status = tk.StringVar(value="Not connected")
        ttk.Label(self, textvariable=self.status, relief="sunken", anchor="w").pack(fill="x", side="bottom")

    def connect_db(self):
        try:
            if self.conn and self.conn.is_connected():
                self.conn.close()
            self.conn = mysql.connector.connect(
                host=self.host.get(), user=self.user.get(), password=self.password.get(), database=self.database.get()
            )
            messagebox.showinfo("Success", "Database connection successful!")
            self.status.set("Connected to online_store_005")
            self.show_dashboard()
        except Error as e:
            messagebox.showerror("Connection Error", str(e))
            self.status.set("Connection failed")

    def ensure_conn(self):
        if not self.conn or not self.conn.is_connected():
            messagebox.showwarning("Not connected", "Click Connect first.")
            return False
        return True

    def fetch(self, sql, params=None):
        if not self.ensure_conn():
            return [], []
        try:
            cur = self.conn.cursor()
            cur.execute(sql, params or ())
            cols = [d[0] for d in cur.description]
            rows = cur.fetchall()
            cur.close()
            return cols, rows
        except Error as e:
            messagebox.showerror("SQL Error", str(e))
            return [], []

    def execute(self, sql, params=None):
        if not self.ensure_conn():
            return False
        try:
            cur = self.conn.cursor()
            cur.execute(sql, params or ())
            self.conn.commit()
            cur.close()
            return True
        except Error as e:
            self.conn.rollback()
            messagebox.showerror("SQL Error", str(e))
            return False

    def show_rows(self, cols, rows):
        self.tree.delete(*self.tree.get_children())
        self.tree["columns"] = cols
        for col in cols:
            self.tree.heading(col, text=col)
            self.tree.column(col, width=155, anchor="w")
        for row in rows:
            self.tree.insert("", "end", values=row)
        self.status.set(f"{len(rows)} row(s) displayed")

    def load_query(self, sql):
        self.current_query = sql
        cols, rows = self.fetch(sql)
        self.show_rows(cols, rows)

    def load_table(self, table):
        self.load_query(f"SELECT * FROM {table};")

    def refresh_current(self):
        if self.current_query:
            self.load_query(self.current_query)
        else:
            self.show_dashboard()

    def show_dashboard(self):
        sql = """
        SELECT 'Products' AS object_005, COUNT(*) AS count_005 FROM products_005
        UNION ALL SELECT 'Customers', COUNT(*) FROM customers_005
        UNION ALL SELECT 'Orders', COUNT(*) FROM orders_005
        UNION ALL SELECT 'Payments', COUNT(*) FROM payments_005
        UNION ALL SELECT 'Inventory Records', COUNT(*) FROM inventory_005
        UNION ALL SELECT 'Low Stock Warnings', COUNT(*) FROM low_stock_warnings_005
        UNION ALL SELECT 'Completed Orders', COUNT(*) FROM orders_005 WHERE order_status_005='Completed'
        UNION ALL SELECT 'Pending Orders', COUNT(*) FROM orders_005 WHERE order_status_005='Pending';
        """
        self.load_query(sql)

    def show_order_details(self):
        sql = """
        SELECT o.order_number_005, c.full_name_005 AS customer_name_005,
               p.product_name_005, oi.quantity_005, oi.unit_price_005,
               oi.discount_percent_005, oi.subtotal_005, o.order_status_005
        FROM orders_005 o
        JOIN customers_005 c ON c.customer_id_005=o.customer_id_005
        JOIN order_items_005 oi ON oi.order_id_005=o.order_id_005
        JOIN products_005 p ON p.product_id_005=oi.product_id_005
        ORDER BY o.order_number_005, p.product_name_005;
        """
        self.load_query(sql)

    def search_products(self):
        kw = "%" + self.search_text.get().strip() + "%"
        sql = """
        SELECT * FROM products_005
        WHERE product_name_005 LIKE %s OR sku_005 LIKE %s OR product_status_005 LIKE %s;
        """
        cols, rows = self.fetch(sql, (kw, kw, kw))
        self.show_rows(cols, rows)

    def search_customers(self):
        kw = "%" + self.search_text.get().strip() + "%"
        sql = """
        SELECT * FROM customers_005
        WHERE full_name_005 LIKE %s OR email_005 LIKE %s OR phone_005 LIKE %s;
        """
        cols, rows = self.fetch(sql, (kw, kw, kw))
        self.show_rows(cols, rows)

    def selected_id(self, col_name):
        selected = self.tree.focus()
        if not selected:
            messagebox.showwarning("No selection", "Select one row first.")
            return None
        cols = list(self.tree["columns"])
        if col_name not in cols:
            messagebox.showwarning("Wrong table", f"Current grid does not contain {col_name}.")
            return None
        values = self.tree.item(selected, "values")
        return values[cols.index(col_name)]

    def complete_selected_order(self):
        order_id = self.selected_id("order_id_005")
        if not order_id:
            return
        if not messagebox.askyesno("Complete Order", "This will fire triggers for inventory and points. Continue?"):
            return
        sql = """
        UPDATE orders_005
        SET order_status_005='Completed'
        WHERE order_id_005=%s AND order_status_005 <> 'Completed';
        """
        if self.execute(sql, (order_id,)):
            messagebox.showinfo("Success", "Order completed. Triggers executed.")
            self.load_table("orders_005")

    def open_product_window(self):
        ProductWindow(self)

    def open_customer_window(self):
        CustomerWindow(self)

class ProductWindow(tk.Toplevel):
    def __init__(self, app):
        super().__init__(app)
        self.app = app
        self.title("Product CRUD - 005")
        self.geometry("520x520")
        fields = [
            ("category_id_005", "Category ID"), ("sku_005", "SKU"), ("product_name_005", "Product Name"),
            ("description_005", "Description"), ("purchase_price_005", "Purchase Price"),
            ("sale_price_005", "Sale Price"), ("member_discount_percent_005", "Discount %"),
            ("product_status_005", "Status: Available/Unavailable/Discontinued")
        ]
        self.v = {}
        for i, (key, label) in enumerate(fields):
            ttk.Label(self, text=label).grid(row=i, column=0, sticky="w", padx=8, pady=5)
            self.v[key] = tk.StringVar()
            ttk.Entry(self, textvariable=self.v[key], width=42).grid(row=i, column=1, padx=8, pady=5)
        ttk.Label(self, text="Product ID for Update/Delete").grid(row=8, column=0, sticky="w", padx=8, pady=5)
        self.pid = tk.StringVar()
        ttk.Entry(self, textvariable=self.pid, width=42).grid(row=8, column=1, padx=8, pady=5)
        ttk.Button(self, text="Add Product", command=self.add).grid(row=9, column=0, padx=8, pady=12)
        ttk.Button(self, text="Update Product", command=self.update).grid(row=9, column=1, padx=8, pady=12)
        ttk.Button(self, text="Delete Product", command=self.delete).grid(row=10, column=0, padx=8, pady=6)
        ttk.Button(self, text="Reload Products", command=lambda: self.app.load_table("products_005")).grid(row=10, column=1, padx=8, pady=6)

    def values(self):
        return tuple(self.v[k].get() for k in ["category_id_005","sku_005","product_name_005","description_005","purchase_price_005","sale_price_005","member_discount_percent_005","product_status_005"])

    def add(self):
        sql = """
        INSERT INTO products_005(category_id_005, sku_005, product_name_005, description_005,
        purchase_price_005, sale_price_005, member_discount_percent_005, product_status_005)
        VALUES (%s,%s,%s,%s,%s,%s,%s,%s);
        """
        if self.app.execute(sql, self.values()):
            messagebox.showinfo("Success", "Product added.")
            self.app.load_table("products_005")

    def update(self):
        sql = """
        UPDATE products_005 SET category_id_005=%s, sku_005=%s, product_name_005=%s,
        description_005=%s, purchase_price_005=%s, sale_price_005=%s,
        member_discount_percent_005=%s, product_status_005=%s WHERE product_id_005=%s;
        """
        if self.app.execute(sql, self.values() + (self.pid.get(),)):
            messagebox.showinfo("Success", "Product updated.")
            self.app.load_table("products_005")

    def delete(self):
        if messagebox.askyesno("Confirm", "Delete product? Only products not used in orders can be deleted."):
            if self.app.execute("DELETE FROM products_005 WHERE product_id_005=%s;", (self.pid.get(),)):
                messagebox.showinfo("Success", "Product deleted.")
                self.app.load_table("products_005")

class CustomerWindow(tk.Toplevel):
    def __init__(self, app):
        super().__init__(app)
        self.app = app
        self.title("Customer CRUD - 005")
        self.geometry("520x470")
        fields = [
            ("full_name_005", "Full Name"), ("email_005", "Email"), ("phone_005", "Phone"),
            ("address_005", "Address"), ("is_member_005", "Is Member: 1 or 0"),
            ("points_rate_005", "Points Rate"), ("customer_status_005", "Status: Active/Inactive")
        ]
        self.v = {}
        for i, (key, label) in enumerate(fields):
            ttk.Label(self, text=label).grid(row=i, column=0, sticky="w", padx=8, pady=5)
            self.v[key] = tk.StringVar()
            ttk.Entry(self, textvariable=self.v[key], width=42).grid(row=i, column=1, padx=8, pady=5)
        ttk.Label(self, text="Customer ID for Update/Delete").grid(row=7, column=0, sticky="w", padx=8, pady=5)
        self.cid = tk.StringVar()
        ttk.Entry(self, textvariable=self.cid, width=42).grid(row=7, column=1, padx=8, pady=5)
        ttk.Button(self, text="Add Customer", command=self.add).grid(row=8, column=0, padx=8, pady=12)
        ttk.Button(self, text="Update Customer", command=self.update).grid(row=8, column=1, padx=8, pady=12)
        ttk.Button(self, text="Delete Customer", command=self.delete).grid(row=9, column=0, padx=8, pady=6)
        ttk.Button(self, text="Reload Customers", command=lambda: self.app.load_table("customers_005")).grid(row=9, column=1, padx=8, pady=6)

    def values(self):
        return tuple(self.v[k].get() for k in ["full_name_005","email_005","phone_005","address_005","is_member_005","points_rate_005","customer_status_005"])

    def add(self):
        sql = """
        INSERT INTO customers_005(full_name_005, email_005, phone_005, address_005,
        is_member_005, points_rate_005, customer_status_005)
        VALUES (%s,%s,%s,%s,%s,%s,%s);
        """
        if self.app.execute(sql, self.values()):
            messagebox.showinfo("Success", "Customer added.")
            self.app.load_table("customers_005")

    def update(self):
        sql = """
        UPDATE customers_005 SET full_name_005=%s, email_005=%s, phone_005=%s, address_005=%s,
        is_member_005=%s, points_rate_005=%s, customer_status_005=%s WHERE customer_id_005=%s;
        """
        if self.app.execute(sql, self.values() + (self.cid.get(),)):
            messagebox.showinfo("Success", "Customer updated.")
            self.app.load_table("customers_005")

    def delete(self):
        if messagebox.askyesno("Confirm", "Delete customer? Customers with orders cannot be deleted."):
            if self.app.execute("DELETE FROM customers_005 WHERE customer_id_005=%s;", (self.cid.get(),)):
                messagebox.showinfo("Success", "Customer deleted.")
                self.app.load_table("customers_005")

if __name__ == "__main__":
    app = OnlineStoreApp()
    app.mainloop()

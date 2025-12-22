CREATE TRIGGER update_stocks
BEFORE INSERT ON order_details
FOR EACH ROW
EXECUTE FUNCTION reduce_stock();

CREATE OR REPLACE FUNCTION reduce_stock()
RETURN TRIGGER AS $$
BEGIN update books set stock = stock - NEW.quantity where book_id = new.book_id;
RETURN NEW;
END;
$$ LANGUAGE plpgsql;



-- insert into order_log values(1,1,2,LOCALTIMESTAMP,'Buy',LOCALTIMESTAMP);

CREATE FUNCTION before_insert_order_log()
RETURNS TRIGGER
LANGUAGE PLPGSQL
AS $$
BEGIN
	IF NEW.created_at IS NULL THEN
		NEW.created_at :=LOCALTIMESTAMP;
	END IF;

	IF NEW.updated_at IS NULL THEN
		NEW.updated_at := LOCALTIMESTAMP;
	END IF;

	RETURN NEW;

END;
$$;


CREATE TRIGGER new_order_log_trigger
BEFORE INSERT ON order_log
FOR EACH ROW
EXECUTE FUNCTION before_insert_order_log();

**FREE
ctl-opt nomain;

dcl-f ORDERS keyed;

dcl-proc read_orders_by_cursor export;
  dcl-pi *n ind;
    order_id char(10);
  end-pi;

  dcl-s found ind inz(*off);

  exec sql DECLARE C1 CURSOR FOR
    SELECT * FROM ORDERS WHERE ORDER_ID = :order_id;
  exec sql OPEN C1;
  exec sql FETCH C1 INTO :found;
  exec sql CLOSE C1;
  exec sql GET DIAGNOSTICS :found = ROW_COUNT;
  exec sql COMMIT;
end-proc;

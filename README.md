The query works by:  

Joining the purchases table to itself (p1 and p2) on customer_id.

Filtering for purchases where p2.purchase_date > p1.purchase_date.

Using MIN(p2.purchase_date) to find the earliest next purchase.

Applying DATEDIFF to calculate the days until next purchase.

Note : This Query reads DATEDIFF() parsing two arguments - unlike three arguments in SQL-t server

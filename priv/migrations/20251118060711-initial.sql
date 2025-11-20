--- migration:up
CREATE TYPE some_enum AS ENUM ('foo', 'bar');

CREATE TABLE my_enums
(
	my_enum some_enum
);

--- migration:down
DROP TABLE my_enums;
DROP TYPE some_enum;

--- migration:end

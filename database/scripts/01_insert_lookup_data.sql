-- =====================================================
-- Project: Rwanda Fish Production and Sustainability
-- Student: Malise Uwase Sangwa
-- Student ID: 29195
-- Group: B
-- Phase IV: Lookup Data
-- =====================================================

INSERT INTO COUNTRIES VALUES (646, 'Rwanda');

INSERT INTO SPECIES VALUES
('CLZ', 'North African catfish (Clarias gariepinus)');

INSERT INTO SPECIES VALUES
('FCP', 'Common carp (Cyprinus carpio)');

INSERT INTO SPECIES VALUES
('FRF', 'Freshwater fishes, not elsewhere included');

INSERT INTO SPECIES VALUES
('TLN', 'Nile tilapia (Oreochromis niloticus)');

INSERT INTO SPECIES VALUES
('ULL', 'Spirulina platensis');

INSERT INTO FAO_AREAS VALUES
(1, 'Africa - Inland waters');

INSERT INTO ENVIRONMENTS VALUES
('IN', 'Inland waters');

INSERT INTO MEASURES VALUES
('Q_tlw', 'Quantity in tonnes live weight');

INSERT INTO STATUSES VALUES ('A', 'Official data');
INSERT INTO STATUSES VALUES ('I', 'Imputed by FAO');
INSERT INTO STATUSES VALUES ('N', 'Not significant');

COMMIT;
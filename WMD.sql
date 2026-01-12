-- WMD
-- Author: Professional
-- DateCreated: 1/12/2026 11:37:52 PM
--------------------------------------------------------------
INSERT INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId) VALUES
('CONV_WMD_RANGE_BOOST', 'MODIFIER_PLAYER_WMDs_ADJUST_ICBM_STRIKE_RANGE', NULL);

INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
('CONV_WMD_RANGE_BOOST', 'Amount', '10');  -- +10 range

INSERT INTO TechnologyModifiers (TechnologyType, ModifierId) VALUES
('TECH_SATELLITES', 'CONV_WMD_RANGE_BOOST');
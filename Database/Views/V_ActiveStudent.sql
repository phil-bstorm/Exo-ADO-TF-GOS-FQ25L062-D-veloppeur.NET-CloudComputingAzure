-- 1) Utilisation d'une Vue sert à limiter que l'utilisateur/développpeur peut voir
-- 2) Utilisation d'une Vue sert simplifier une requête

CREATE VIEW [dbo].[V_ActiveStudent]
	AS SELECT * FROM [Student]
	WHERE [Active] = 1;
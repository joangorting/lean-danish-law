import DkLaw.Basic

namespace DkLaw.D.B20230086405
open DkLaw

def law : Law :=
  ⟨"B20230086405", "/eli/lta/2023/864", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ændring af bekendtgørelse om erhvervsakademiuddannelser og professionsbacheloruddannelser og bekendtgørelse om ændring af bekendtgørelse om videregåend", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230086405

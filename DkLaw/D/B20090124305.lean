import DkLaw.Basic

namespace DkLaw.D.B20090124305
open DkLaw

def law : Law :=
  ⟨"B20090124305", "/eli/lta/2009/1243", "BEKH",
   "Bekendtgørelse om aftagerpaneler ved Kulturministeriets videregående uddannelsesinstitutioner", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090124305

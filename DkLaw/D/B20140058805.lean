import DkLaw.Basic

namespace DkLaw.D.B20140058805
open DkLaw

def law : Law :=
  ⟨"B20140058805", "/eli/lta/2014/588", "BEKH",
   "Bekendtgørelse for Færøerne om lægers anmeldelse af Creutzfeldt-Jakob sygdom og beslægtede spongiforme encefalopatier", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140058805

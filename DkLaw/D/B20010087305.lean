import DkLaw.Basic

namespace DkLaw.D.B20010087305
open DkLaw

def law : Law :=
  ⟨"B20010087305", "/eli/lta/2001/873", "BEKH",
   "Bekendtgørelse om regulering af præmier for gruppeforsikringen efter § 63, stk. 1, i anordning om ikrafttræden af lov om sikring mod følger af arbejdsskade i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010087305

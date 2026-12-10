import DkLaw.Basic

namespace DkLaw.D.B20190163905
open DkLaw

def law : Law :=
  ⟨"B20190163905", "/eli/lta/2019/1639", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse for Færøerne om regulering af beløb i henhold til anordning om ikrafttræden for Færøerne af udlændingeloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190163905

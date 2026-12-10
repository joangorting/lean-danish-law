import DkLaw.Basic

namespace DkLaw.D.B20220128105
open DkLaw

def law : Law :=
  ⟨"B20220128105", "/eli/lta/2022/1281", "BEKH",
   "Bekendtgørelse for Færøerne om ophævelse af bekendtgørelse om Trafik-, Bygge- og Boligstyrelsens gebyrer og afgifter på luftfartsområdet m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220128105

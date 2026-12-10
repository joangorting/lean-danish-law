import DkLaw.Basic

namespace DkLaw.D.B20170074905
open DkLaw

def law : Law :=
  ⟨"B20170074905", "/eli/lta/2017/749", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indsendelse af underretninger m.v. til Statsadvokaten for Særlig Økonomisk og International Kriminalitet for landbaserede kasinoer og online kasinoer", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170074905

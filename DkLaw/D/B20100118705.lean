import DkLaw.Basic

namespace DkLaw.D.B20100118705
open DkLaw

def law : Law :=
  ⟨"B20100118705", "/eli/lta/2010/1187", "BEKH",
   "Bekendtgørelse om lukkedag for anmeldelse af dokumenter til tinglysning i bilbogen", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100118705

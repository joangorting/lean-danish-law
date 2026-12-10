import DkLaw.Basic

namespace DkLaw.D.B20090076405
open DkLaw

def law : Law :=
  ⟨"B20090076405", "/eli/lta/2009/764", "BEKH",
   "Bekendtgørelse om lukkeperiode for anmeldelse af dokumenter til tinglysning i tingbogen", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090076405

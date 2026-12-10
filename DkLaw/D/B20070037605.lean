import DkLaw.Basic

namespace DkLaw.D.B20070037605
open DkLaw

def law : Law :=
  ⟨"B20070037605", "/eli/lta/2007/376", "BEKH",
   "Bekendtgørelse for Grønland om anmeldelse af det tekniske grundlag m.v. for livsforsikringsvirksomhed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070037605

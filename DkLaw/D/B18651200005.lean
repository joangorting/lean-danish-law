import DkLaw.Basic

namespace DkLaw.D.B18651200005
open DkLaw

def law : Law :=
  ⟨"B18651200005", "/eli/retsinfo/1865/12000", "BEKH",
   "Bekjendtgørelse ang. Anerkjendelse af de til den Biskoppelig Methodistiske Kirke her i Landet hørende Trossamfund", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18651200005

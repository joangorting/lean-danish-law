import DkLaw.Basic

namespace DkLaw.D.B20040078005
open DkLaw

def law : Law :=
  ⟨"B20040078005", "/eli/lta/2004/780", "BEKH",
   "Bekendtgørelse for Færøerne om arbejdstageres valg af medlemmer til bestyrelsen i Værdipapircentralen", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040078005

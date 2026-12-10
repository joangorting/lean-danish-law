import DkLaw.Basic

namespace DkLaw.D.B19960057805
open DkLaw

def law : Law :=
  ⟨"B19960057805", "/eli/lta/1996/578", "BEKH",
   "Bekendtgørelse for Grønland om ægteskabs indgåelse og opløsning", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960057805

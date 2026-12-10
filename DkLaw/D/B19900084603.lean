import DkLaw.Basic

namespace DkLaw.D.B19900084603
open DkLaw

def law : Law :=
  ⟨"B19900084603", "/eli/lta/1990/846", "ANDH",
   "Anordning om ophævelse af anordning, udstedt i medfør af lov om forsvarets personel", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900084603

import DkLaw.Basic

namespace DkLaw.D.B19990003605
open DkLaw

def law : Law :=
  ⟨"B19990003605", "/eli/lta/1999/36", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indførsel af frugt og grønsager med oprindelse i eller afsendt fra Uganda, Kenya, Tanzania og Mozambique.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990003605

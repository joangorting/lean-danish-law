import DkLaw.Basic

namespace DkLaw.D.B19700006205
open DkLaw

def law : Law :=
  ⟨"B19700006205", "/eli/lta/1970/62", "BEKH",
   "Bekendtgørelse om landets inddeling i amtskommuner og kommuner.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19700006205

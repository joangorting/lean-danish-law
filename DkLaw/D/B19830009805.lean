import DkLaw.Basic

namespace DkLaw.D.B19830009805
open DkLaw

def law : Law :=
  ⟨"B19830009805", "/eli/lta/1983/98", "BEKH",
   "Bekendtgørelse om ændringer i landets inddeling i kommuner og amtskommuner samt folketingsvalgkredse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19830009805

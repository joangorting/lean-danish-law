import DkLaw.Basic

namespace DkLaw.D.B19800003005
open DkLaw

def law : Law :=
  ⟨"B19800003005", "/eli/lta/1980/30", "BEKH",
   "Bekendtgørelse om ændringer i landets inddeling i kommuner og amtskommuner samt folketingsvalgkredse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19800003005

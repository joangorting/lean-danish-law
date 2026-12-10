import DkLaw.Basic

namespace DkLaw.D.B19790003505
open DkLaw

def law : Law :=
  ⟨"B19790003505", "/eli/lta/1979/35", "BEKH",
   "Bekendtgørelse om ændringer i landets inddeling i kommuner og amtskommuner samt folketingsvalgkredse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19790003505

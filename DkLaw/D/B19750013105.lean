import DkLaw.Basic

namespace DkLaw.D.B19750013105
open DkLaw

def law : Law :=
  ⟨"B19750013105", "/eli/lta/1975/131", "BEKH",
   "Bekendtgørelse om ændringer af landets inddeling i kommuner og amtskommuner samt folketingsvalgkredse.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19750013105

import DkLaw.Basic

namespace DkLaw.D.B19870017205
open DkLaw

def law : Law :=
  ⟨"B19870017205", "/eli/lta/1987/172", "BEKH",
   "Bekendtgørelse om ændringer af landets inddeling i kommuner og amtskommuner samt folketingsvalgkredse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870017205

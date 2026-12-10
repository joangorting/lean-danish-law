import DkLaw.Basic

namespace DkLaw.D.B19860005405
open DkLaw

def law : Law :=
  ⟨"B19860005405", "/eli/lta/1986/54", "BEKH",
   "Bekendtgørelse om ændringer i landets inddeling i kommuner og amtskommuner samt folketingsvalgkredse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19860005405

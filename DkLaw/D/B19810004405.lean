import DkLaw.Basic

namespace DkLaw.D.B19810004405
open DkLaw

def law : Law :=
  ⟨"B19810004405", "/eli/lta/1981/44", "BEKH",
   "Bekendtgørelse om ændringer i landets inddeling i kommuner og amtskommuner samt folketingsvalgkredse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19810004405

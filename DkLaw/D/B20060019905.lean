import DkLaw.Basic

namespace DkLaw.D.B20060019905
open DkLaw

def law : Law :=
  ⟨"B20060019905", "/eli/lta/2006/199", "BEKH",
   "Bekendtgørelse for Færøerne om registrering m.v. af fondsaktiver i en værdipapircentral", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060019905

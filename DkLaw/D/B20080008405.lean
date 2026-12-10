import DkLaw.Basic

namespace DkLaw.D.B20080008405
open DkLaw

def law : Law :=
  ⟨"B20080008405", "/eli/lta/2008/84", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om filialer m.v. af udenlandske forsikringsselskaber, der driver genforsikringsvirksomhed i Danmark", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080008405

import DkLaw.Basic

namespace DkLaw.D.B19950065105
open DkLaw

def law : Law :=
  ⟨"B19950065105", "/eli/lta/1995/651", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Offentlig information, Statens Information og Det Administrative Bibliotek)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950065105

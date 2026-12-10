import DkLaw.Basic

namespace DkLaw.D.B19980045405
open DkLaw

def law : Law :=
  ⟨"B19980045405", "/eli/lta/1998/454", "BEKH",
   "Bekendtgørelse for Grønland om udarbejdelse, indhold og godkendelse af skibsberedskabsplaner ved olieforurening", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980045405

import DkLaw.Basic

namespace DkLaw.D.B20060080605
open DkLaw

def law : Law :=
  ⟨"B20060080605", "/eli/lta/2006/806", "BEKH",
   "Bekendtgørelse om den erhvervsgymnasiale uddannelse til højere handelseksamen i Grønland (Hhx-bekendtgørelsen for Grønland)", "HHX-bekendtgørelsen for Grønland",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060080605

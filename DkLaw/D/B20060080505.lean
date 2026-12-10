import DkLaw.Basic

namespace DkLaw.D.B20060080505
open DkLaw

def law : Law :=
  ⟨"B20060080505", "/eli/lta/2006/805", "BEKH",
   "Bekendtgørelse om den erhvervsgymnasiale uddannelse til højere teknisk eksamen i Grønland (Htx-bekendtgørelsen)", "HTX-bekendtgørelsen",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060080505

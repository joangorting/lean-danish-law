import DkLaw.Basic

namespace DkLaw.D.B20220043405
open DkLaw

def law : Law :=
  ⟨"B20220043405", "/eli/lta/2022/434", "BEKH",
   "Bekendtgørelse om forkortelse af virkningsperiode for forbuddene i lov om restriktioner på transaktioner med kontanter og værdipapirer i danske kroner til Rusland og Belarus", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220043405

import DkLaw.Basic

namespace DkLaw.D.B20220146905
open DkLaw

def law : Law :=
  ⟨"B20220146905", "/eli/lta/2022/1469", "BEKH",
   "Bekendtgørelse om størrelsen pr. 1. januar 2023 af bidrag til Lønmodtagernes Fond for Tilgodehavende Feriemidler", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220146905

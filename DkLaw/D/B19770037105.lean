import DkLaw.Basic

namespace DkLaw.D.B19770037105
open DkLaw

def law : Law :=
  ⟨"B19770037105", "/eli/lta/1977/371", "BEKH",
   "Bekendtgørelse om takstmæssigt fastsatte sagsomkostninger i straffesager.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19770037105

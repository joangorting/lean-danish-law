import DkLaw.Basic

namespace DkLaw.D.B20210123005
open DkLaw

def law : Law :=
  ⟨"B20210123005", "/eli/lta/2021/1230", "BEKH",
   "Bekendtgørelse om udstedelse af dokumenter uden underskrift eller med maskinelt gengivet underskrift", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210123005

import DkLaw.Basic

namespace DkLaw.D.B20220064505
open DkLaw

def law : Law :=
  ⟨"B20220064505", "/eli/lta/2022/645", "BEKH",
   "Bekendtgørelse om undtagelse af regler i blodforsyningsloven og vævsloven for fremmede militære styrker", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220064505

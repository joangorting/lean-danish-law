import DkLaw.Basic

namespace DkLaw.D.B20230164105
open DkLaw

def law : Law :=
  ⟨"B20230164105", "/eli/lta/2023/1641", "BEKH",
   "Bekendtgørelse for Grønland om betaling for kontrol i fødevarevirksomheder, fodervirksomheder og virksomheder, der fremstiller animalske biprodukter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 2⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 11, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 2", "8", 3⟩, ⟨"§ 11, stk. 3", "11", 4⟩, ⟨"§ 11, stk. 5", "8", 0⟩, ⟨"§ 12, stk. 1", "3", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "5", 3⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 14", "1", 0⟩, ⟨"§ 15", "2", 0⟩, ⟨"§ 16", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230164105

import DkLaw.Basic

namespace DkLaw.D.B20200015805
open DkLaw

def law : Law :=
  ⟨"B20200015805", "/eli/lta/2020/158", "BEKH",
   "Bekendtgørelse om udenrigstjenestens bistand til ikkerepræsenterede unionsborgere i tredjelande", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 3", "1", 2⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 2", "1", 2⟩, ⟨"§ 5, stk. 3", "1", 3⟩, ⟨"§ 6, stk. 2", "1", 3⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 2", "1", 2⟩, ⟨"§ 7, stk. 2", "1", 3⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 10, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "1", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "1", 1⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 12, stk. 1", "1", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200015805

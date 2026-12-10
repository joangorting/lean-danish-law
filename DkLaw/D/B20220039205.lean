import DkLaw.Basic

namespace DkLaw.D.B20220039205
open DkLaw

def law : Law :=
  ⟨"B20220039205", "/eli/lta/2022/392", "BEKH",
   "Bekendtgørelse om pulje til offentligt tilgængelige ladestandere på private arealer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 4, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "14", 2⟩, ⟨"§ 9, stk. 2", "4", 1⟩, ⟨"§ 9, stk. 6", "10", 0⟩, ⟨"§ 9, stk. 6", "11", 0⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 10", "9", 3⟩, ⟨"§ 10", "9", 6⟩, ⟨"§ 10", "4", 2⟩, ⟨"§ 11", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220039205

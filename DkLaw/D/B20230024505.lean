import DkLaw.Basic

namespace DkLaw.D.B20230024505
open DkLaw

def law : Law :=
  ⟨"B20230024505", "/eli/lta/2023/245", "BEKH",
   "Bekendtgørelse om produktgodkendelsesprocedurer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "6", 3⟩, ⟨"§ 1, stk. 2", "7", 2⟩, ⟨"§ 1, stk. 2", "14", 0⟩, ⟨"§ 1, stk. 2", "19", 0⟩, ⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 1, stk. 3", "14", 0⟩, ⟨"§ 1, stk. 4", "4", 0⟩, ⟨"§ 1, stk. 4", "14", 0⟩, ⟨"§ 1, stk. 5", "4", 0⟩, ⟨"§ 1, stk. 5", "14", 0⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 2", "1", 2⟩, ⟨"§ 2", "1", 3⟩, ⟨"§ 2", "1", 4⟩, ⟨"§ 2", "1", 5⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 15", "5", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 2", "9", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230024505

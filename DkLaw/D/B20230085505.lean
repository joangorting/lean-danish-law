import DkLaw.Basic

namespace DkLaw.D.B20230085505
open DkLaw

def law : Law :=
  ⟨"B20230085505", "/eli/lta/2023/855", "BEKH",
   "Bekendtgørelse om Banedanmarks opgaver og beføjelser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 13", "1", 0⟩, ⟨"§ 13", "2", 0⟩, ⟨"§ 13", "7", 0⟩, ⟨"§ 13", "8", 0⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 18", "28", 0⟩, ⟨"§ 19, stk. 1", "6", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 20, stk. 1", "2", 1⟩, ⟨"§ 20, stk. 2", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 18", "§ 28", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230085505

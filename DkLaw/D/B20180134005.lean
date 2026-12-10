import DkLaw.Basic

namespace DkLaw.D.B20180134005
open DkLaw

def law : Law :=
  ⟨"B20180134005", "/eli/lta/2018/1340", "BEKH",
   "Bekendtgørelse om ansvarsforsikring af speedbåde med en skroglængde under 15 meter, vandscootere og lignende fartøjer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "154 a", 1⟩, ⟨"§ 1, stk. 1", "175", 0⟩, ⟨"§ 1, stk. 2", "154 a", 2⟩, ⟨"§ 1, stk. 3", "155", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "1", 1⟩, ⟨"§ 2, stk. 4", "4", 1⟩, ⟨"§ 2, stk. 4", "3", 1⟩, ⟨"§ 2, stk. 4", "6", 1⟩, ⟨"§ 2, stk. 4", "6", 2⟩, ⟨"§ 2, stk. 4", "6", 3⟩, ⟨"§ 2, stk. 4", "6", 4⟩, ⟨"§ 2, stk. 4", "6", 5⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 3", "154 b", 2⟩, ⟨"§ 5", "175", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 5", "154 a", 3⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 6, stk. 6", "2", 4⟩, ⟨"§ 6, stk. 6", "2", 0⟩, ⟨"§ 6, stk. 6", "6", 1⟩, ⟨"§ 6, stk. 6", "6", 2⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 5⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 3", "6", 1⟩, ⟨"§ 8, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 3", "6", 4⟩, ⟨"§ 8, stk. 3", "6", 5⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 154 a", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 175", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 154 a", "missing_para"⟩, ⟨"§ 1, stk. 3", "§ 155", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 154 b", "missing_para"⟩, ⟨"§ 5", "§ 175", "missing_para"⟩, ⟨"§ 6, stk. 5", "§ 154 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180134005

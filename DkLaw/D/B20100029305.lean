import DkLaw.Basic

namespace DkLaw.D.B20100029305
open DkLaw

def law : Law :=
  ⟨"B20100029305", "/eli/lta/2010/293", "BEKH",
   "Bekendtgørelse om delegation af visse opgaver og beføjelser ved projekteringen af Femern Bælt-forbindelsen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100029305

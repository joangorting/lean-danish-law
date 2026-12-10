import DkLaw.Basic

namespace DkLaw.D.B20130058005
open DkLaw

def law : Law :=
  ⟨"B20130058005", "/eli/lta/2013/580", "BEKH",
   "Bekendtgørelse om Kystdirektoratets opgaver og beføjelser og om klageadgang", "Delegationsbekendtgørelsen for Kystdirektoratet",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "10", 0⟩, ⟨"§ 3", "16", 1⟩, ⟨"§ 3", "16 a", 1⟩, ⟨"§ 3", "17", 4⟩, ⟨"§ 3", "19 a", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "8", 0⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 5, stk. 1", "12", 0⟩, ⟨"§ 5, stk. 1", "15", 0⟩, ⟨"§ 5, stk. 1", "9", 0⟩, ⟨"§ 9", "12", 0⟩, ⟨"§ 9", "13", 0⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 13", "3", 0⟩, ⟨"§ 13", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 16 a", "missing_para"⟩, ⟨"§ 3", "§ 17", "missing_para"⟩, ⟨"§ 3", "§ 19 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130058005

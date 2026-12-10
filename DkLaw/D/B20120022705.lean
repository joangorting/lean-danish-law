import DkLaw.Basic

namespace DkLaw.D.B20120022705
open DkLaw

def law : Law :=
  ⟨"B20120022705", "/eli/lta/2012/227", "BEKH",
   "Bekendtgørelse om salg af almene familieboliger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "1", 1⟩, ⟨"§ 3", "7", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "1", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 12, stk. 2", "8", 1⟩, ⟨"§ 12, stk. 2", "8", 2⟩, ⟨"§ 14, stk. 3", "15", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 3⟩, ⟨"§ 16", "13", 1⟩, ⟨"§ 16", "75 f", 0⟩, ⟨"§ 17, stk. 2", "75 j", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 16", "§ 75 f", "missing_para"⟩, ⟨"§ 17, stk. 2", "§ 75 j", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120022705

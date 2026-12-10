import DkLaw.Basic

namespace DkLaw.D.B20170025205
open DkLaw

def law : Law :=
  ⟨"B20170025205", "/eli/lta/2017/252", "BEKH",
   "Bekendtgørelse om støtte m.v. til inklusionsboliger for psykisk og socialt sårbare personer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 9, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 7", "9", 0⟩, ⟨"§ 1, stk. 7", "1", 3⟩, ⟨"§ 1, stk. 8", "1", 7⟩, ⟨"§ 1, stk. 9", "1", 3⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 2", "1", 2⟩, ⟨"§ 2", "1", 3⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 2", "1", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "1", 3⟩, ⟨"§ 8, stk. 2", "1", 3⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 1", "1", 3⟩, ⟨"§ 10", "1", 3⟩, ⟨"§ 11, stk. 1", "1", 3⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 1", "1", 3⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 13, stk. 1", "1", 3⟩, ⟨"§ 13, stk. 1", "8", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14", "1", 3⟩, ⟨"§ 14", "1", 7⟩, ⟨"§ 14", "16", 2⟩, ⟨"§ 16, stk. 1", "11", 2⟩, ⟨"§ 17", "15", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170025205

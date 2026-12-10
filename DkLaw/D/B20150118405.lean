import DkLaw.Basic

namespace DkLaw.D.B20150118405
open DkLaw

def law : Law :=
  ⟨"B20150118405", "/eli/lta/2015/1184", "BEKH",
   "Bekendtgørelse om tilskud til elbusser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 8, []⟩ .leaf) "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "1", 0⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 3, stk. 7", "1", 0⟩, ⟨"§ 3, stk. 8", "3", 2⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 4, stk. 4", "5", 0⟩, ⟨"§ 6, stk. 2", "1", 0⟩, ⟨"§ 7, stk. 3", "6", 2⟩, ⟨"§ 10, stk. 4", "4", 3⟩, ⟨"§ 10, stk. 4", "4", 4⟩, ⟨"§ 11", "4", 3⟩, ⟨"§ 13, stk. 1", "4", 3⟩, ⟨"§ 13, stk. 2", "14", 0⟩, ⟨"§ 13, stk. 3", "14", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 3", "4", 3⟩, ⟨"§ 17, stk. 4", "14", 0⟩, ⟨"§ 18, stk. 1", "15", 2⟩, ⟨"§ 18, stk. 1", "17", 3⟩, ⟨"§ 18, stk. 2", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150118405

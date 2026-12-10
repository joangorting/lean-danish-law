import DkLaw.Basic

namespace DkLaw.D.B20210100105
open DkLaw

def law : Law :=
  ⟨"B20210100105", "/eli/lta/2021/1001", "BEKH",
   "Bekendtgørelse om håndtering af ballastvand og sedimenter fra skibes ballastvandtanke i den eksklusive økonomiske zone ved Grønland", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 2", "9", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "9", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 3", "7", 0⟩, ⟨"§ 5, stk. 4", "7", 0⟩, ⟨"§ 5, stk. 5", "3", 1⟩, ⟨"§ 5, stk. 5", "7", 0⟩, ⟨"§ 5, stk. 6", "7", 1⟩, ⟨"§ 5, stk. 6", "7", 2⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 3", "11", 0⟩, ⟨"§ 7, stk. 3", "11", 4⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 4", "6", 0⟩, ⟨"§ 10, stk. 4", "7", 0⟩, ⟨"§ 11, stk. 1", "11", 4⟩, ⟨"§ 11, stk. 2", "7", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210100105

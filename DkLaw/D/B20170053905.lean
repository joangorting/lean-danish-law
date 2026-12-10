import DkLaw.Basic

namespace DkLaw.D.B20170053905
open DkLaw

def law : Law :=
  ⟨"B20170053905", "/eli/lta/2017/539", "BEKH",
   "Bekendtgørelse om udtømning af olie fra skibe", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 5, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "5", 0⟩, ⟨"§ 4", "6", 0⟩, ⟨"§ 5", "5", 0⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 6, stk. 4", "7", 0⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 7", "10", 0⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 11, stk. 2", "6", 0⟩, ⟨"§ 11, stk. 2", "9", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 1", "6", 1⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 1", "10", 1⟩, ⟨"§ 16, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 1", "6", 2⟩, ⟨"§ 16, stk. 1", "6", 3⟩, ⟨"§ 16, stk. 1", "10", 2⟩, ⟨"§ 16, stk. 1", "10", 3⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 4", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170053905

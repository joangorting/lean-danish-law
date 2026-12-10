import DkLaw.Basic

namespace DkLaw.D.B20140102703
open DkLaw

def law : Law :=
  ⟨"B20140102703", "/eli/lta/2014/1027", "ANDH",
   "Anordning om børnekonfirmandundervisning og konfirmation", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 2", "1", 2⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 15, stk. 2", "11", 0⟩, ⟨"§ 15, stk. 2", "16", 0⟩, ⟨"§ 15, stk. 3", "14", 3⟩, ⟨"§ 16, stk. 1", "11", 2⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 19", "4", 0⟩, ⟨"§ 19", "5", 0⟩, ⟨"§ 19", "9", 0⟩, ⟨"§ 19", "14", 0⟩, ⟨"§ 19", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140102703

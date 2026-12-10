import DkLaw.Basic

namespace DkLaw.D.B20030057505
open DkLaw

def law : Law :=
  ⟨"B20030057505", "/eli/lta/2003/575", "BEKH",
   "Bekendtgørelse om bevaring og kassation af arkivalier i amtskommunerne", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "12", 0⟩, ⟨"§ 3, stk. 2", "12", 0⟩, ⟨"§ 4", "12", 0⟩, ⟨"§ 5", "12", 0⟩, ⟨"§ 6", "12", 0⟩, ⟨"§ 7", "12", 0⟩, ⟨"§ 8", "12", 0⟩, ⟨"§ 9", "12", 0⟩, ⟨"§ 10", "12", 0⟩, ⟨"§ 13, stk. 1", "2", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030057505

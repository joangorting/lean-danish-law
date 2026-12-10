import DkLaw.Basic

namespace DkLaw.D.B19970084105
open DkLaw

def law : Law :=
  ⟨"B19970084105", "/eli/lta/1997/841", "BEKH",
   "Bekendtgørelse om kommunernes styrelse under krise eller krig", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 8, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 1", "2", 2⟩, ⟨"§ 8, stk. 2", "3", 1⟩, ⟨"§ 8, stk. 2", "3", 2⟩, ⟨"§ 10", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 1", "§ 2, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19970084105

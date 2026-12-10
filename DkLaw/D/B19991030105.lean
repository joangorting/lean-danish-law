import DkLaw.Basic

namespace DkLaw.D.B19991030105
open DkLaw

def law : Law :=
  ⟨"B19991030105", "/eli/retsinfo/1999/10301", "BEKH",
   "Bekendtgørelse om Fanefjord-Grønsund Vildtreservat", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6", "4", 1⟩, ⟨"§ 7", "4", 1⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 3", "8", 0⟩, ⟨"§ 11", "54", 1⟩, ⟨"§ 11", "3", 0⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 11", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11", "§ 54", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19991030105

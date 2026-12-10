import DkLaw.Basic

namespace DkLaw.D.A20140006929
open DkLaw

def law : Law :=
  ⟨"A20140006929", "/eli/lta/2014/69", "LBKH",
   "Bekendtgørelse af lov om dykkerarbejde og dykkermateriel m.v.", "Dykkerloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"repealed", 0, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "18 a" ⟨"active", 3, []⟩ .leaf)) "18 b" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 7, []⟩ (.node (.node .leaf "25" ⟨"active", 6, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"repealed", 0, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "4", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "8", 1⟩, ⟨"§ 10, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 3", "8", 2⟩, ⟨"§ 10, stk. 3", "9", 2⟩, ⟨"§ 21", "3", 1⟩, ⟨"§ 21", "16", 1⟩, ⟨"§ 24, stk. 1", "3", 1⟩, ⟨"§ 24, stk. 1", "3", 4⟩, ⟨"§ 24, stk. 1", "12", 0⟩, ⟨"§ 24, stk. 1", "16", 1⟩, ⟨"§ 24, stk. 1", "18", 0⟩, ⟨"§ 24, stk. 3", "18", 0⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 24, stk. 4", "24", 3⟩, ⟨"§ 25, stk. 3", "25", 2⟩, ⟨"§ 25, stk. 4", "25", 3⟩, ⟨"§ 25, stk. 5", "25", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20140006929

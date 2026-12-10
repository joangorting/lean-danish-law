import DkLaw.Basic

namespace DkLaw.D.A20110055529
open DkLaw

def law : Law :=
  ⟨"A20110055529", "/eli/lta/2011/555", "LBKH",
   "Bekendtgørelse af lov om samarbejde med Finland, Island, Norge og Sverige angående fuldbyrdelse af straf m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "3 a" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "6 a" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "6 a", 0⟩, ⟨"§ 6 a, stk. 1", "6", 0⟩, ⟨"§ 6 a, stk. 1", "19", 0⟩, ⟨"§ 6 a, stk. 2", "6", 0⟩, ⟨"§ 6 a, stk. 2", "19", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 17", "1", 0⟩, ⟨"§ 17", "3", 0⟩, ⟨"§ 17", "7", 0⟩, ⟨"§ 17", "12", 0⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 20", "1", 0⟩, ⟨"§ 20", "3", 0⟩, ⟨"§ 22", "2", 0⟩, ⟨"§ 22", "5", 0⟩, ⟨"§ 22", "10", 0⟩, ⟨"§ 22", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20110055529

import DkLaw.Basic

namespace DkLaw.D.B20030099505
open DkLaw

def law : Law :=
  ⟨"B20030099505", "/eli/lta/2003/995", "BEKH",
   "Bekendtgørelse om administration af lov om midlertidig kontraktbetinget driftsstøtte til bygning af visse skibstyper", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "8", 0⟩, ⟨"§ 4, stk. 2", "9", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 1", "9", 0⟩, ⟨"§ 10", "2", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "5", 2⟩, ⟨"§ 12, stk. 2", "10", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 13", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030099505

import DkLaw.Basic

namespace DkLaw.D.A20250154029
open DkLaw

def law : Law :=
  ⟨"A20250154029", "/eli/lta/2025/1540", "LBKH",
   "Bekendtgørelse af lov om en terrorforsikringsordning på skadesforsikringsområdet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 6, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "5", 0⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 4", "1", 0⟩, ⟨"§ 3, stk. 5", "1", 0⟩, ⟨"§ 3, stk. 6", "3", 4⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "3", 4⟩, ⟨"§ 5", "3", 5⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 5", "11", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 9, stk. 1", "1", 2⟩, ⟨"§ 15, stk. 2", "3", 2⟩, ⟨"§ 20, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 1", "3", 4⟩, ⟨"§ 21, stk. 1", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250154029

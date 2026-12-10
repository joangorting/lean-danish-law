import DkLaw.Basic

namespace DkLaw.D.B20090136605
open DkLaw

def law : Law :=
  ⟨"B20090136605", "/eli/lta/2009/1366", "BEKH",
   "Bekendtgørelse for Grønland om løbende obligatorisk efteruddannelse for advokater og advokatfuldmægtige", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 3", "4", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 3", "1", 0⟩, ⟨"§ 8, stk. 3", "2", 0⟩, ⟨"§ 8, stk. 3", "9", 0⟩, ⟨"§ 9", "4", 1⟩, ⟨"§ 9", "8", 3⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "11", 0⟩, ⟨"§ 14, stk. 2", "1", 0⟩, ⟨"§ 14, stk. 2", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090136605

import DkLaw.Basic

namespace DkLaw.D.B20150095705
open DkLaw

def law : Law :=
  ⟨"B20150095705", "/eli/lta/2015/957", "BEKH",
   "Bekendtgørelse om åben uddannelse og tilskud til arbejdsmarkedsuddannelser m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 8, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 6, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 5, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 9, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 8", "5", 2⟩, ⟨"§ 5, stk. 8", "5", 3⟩, ⟨"§ 10", "19", 1⟩, ⟨"§ 11", "8", 1⟩, ⟨"§ 12, stk. 1", "13", 3⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 3", "23", 0⟩, ⟨"§ 13, stk. 4", "12", 1⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 19, stk. 1", "5", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 20, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 3", "1", 5⟩, ⟨"§ 21, stk. 4", "3", 2⟩, ⟨"§ 23, stk. 4", "23", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150095705

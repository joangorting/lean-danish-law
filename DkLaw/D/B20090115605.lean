import DkLaw.Basic

namespace DkLaw.D.B20090115605
open DkLaw

def law : Law :=
  ⟨"B20090115605", "/eli/lta/2009/1156", "BEKH",
   "Bekendtgørelse om arbejde og uddannelse m.v. af indsatte i kriminalforsorgens institutioner (beskæftigelsesbekendtgørelsen)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "20", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "20", 0⟩, ⟨"§ 6, stk. 2", "20", 0⟩, ⟨"§ 7", "20", 0⟩, ⟨"§ 8", "20", 0⟩, ⟨"§ 9, stk. 1", "2", 4⟩, ⟨"§ 9, stk. 1", "20", 0⟩, ⟨"§ 10, stk. 1", "20", 0⟩, ⟨"§ 11", "10", 1⟩, ⟨"§ 14, stk. 4", "1", 0⟩, ⟨"§ 15, stk. 1", "6", 0⟩, ⟨"§ 15, stk. 2", "6", 3⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 1", "20", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 17, stk. 1", "20", 0⟩, ⟨"§ 17, stk. 2", "20", 0⟩, ⟨"§ 17, stk. 3", "20", 0⟩, ⟨"§ 17, stk. 4", "16", 3⟩, ⟨"§ 17, stk. 4", "16", 4⟩, ⟨"§ 18, stk. 2", "20", 0⟩, ⟨"§ 19, stk. 2", "20", 0⟩, ⟨"§ 19, stk. 3", "16", 3⟩, ⟨"§ 19, stk. 3", "17", 4⟩, ⟨"§ 20, stk. 1", "4", 0⟩, ⟨"§ 20, stk. 1", "6", 1⟩, ⟨"§ 20, stk. 1", "6", 2⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 1", "9", 0⟩, ⟨"§ 20, stk. 1", "10", 1⟩, ⟨"§ 20, stk. 1", "16", 1⟩, ⟨"§ 20, stk. 1", "17", 1⟩, ⟨"§ 20, stk. 1", "17", 2⟩, ⟨"§ 20, stk. 1", "17", 3⟩, ⟨"§ 20, stk. 1", "18", 2⟩, ⟨"§ 20, stk. 1", "19", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090115605

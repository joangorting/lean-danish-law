import DkLaw.Basic

namespace DkLaw.D.B20110126105
open DkLaw

def law : Law :=
  ⟨"B20110126105", "/eli/lta/2011/1261", "BEKH",
   "Bekendtgørelse om virksomhedsansat kontrolpersonale på fjerkræslagterier", "Virksomhedsansat kontrolpersonalebekendtgørelse",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "10", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 4", "9", 5⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 3", "4", 0⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 3", "12", 2⟩, ⟨"§ 8, stk. 3", "14", 0⟩, ⟨"§ 9, stk. 1", "3", 1⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 4", "8", 2⟩, ⟨"§ 9, stk. 5", "4", 4⟩, ⟨"§ 10, stk. 5", "3", 1⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 2", "10", 2⟩, ⟨"§ 11, stk. 2", "3", 1⟩, ⟨"§ 12, stk. 1", "3", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 1", "10", 2⟩, ⟨"§ 15, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 2", "14", 2⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 3", "3", 1⟩, ⟨"§ 19, stk. 4", "19", 2⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 20, stk. 1", "3", 1⟩, ⟨"§ 20, stk. 1", "4", 3⟩, ⟨"§ 20, stk. 1", "4", 4⟩, ⟨"§ 20, stk. 1", "5", 3⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 1", "8", 2⟩, ⟨"§ 20, stk. 1", "9", 4⟩, ⟨"§ 20, stk. 1", "10", 1⟩, ⟨"§ 20, stk. 1", "10", 4⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 1", "13", 0⟩, ⟨"§ 20, stk. 1", "14", 1⟩, ⟨"§ 20, stk. 1", "14", 2⟩, ⟨"§ 20, stk. 1", "14", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110126105

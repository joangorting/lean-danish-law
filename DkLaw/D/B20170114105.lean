import DkLaw.Basic

namespace DkLaw.D.B20170114105
open DkLaw

def law : Law :=
  ⟨"B20170114105", "/eli/lta/2017/1141", "BEKH",
   "Bekendtgørelse om tilskud til gylleforsuringsanlæg inden for husdyrssektoren", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 5, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 5, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "7", 4⟩, ⟨"§ 8", "18", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 8", "7", 5⟩, ⟨"§ 8", "12", 0⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 9, stk. 1", "9", 3⟩, ⟨"§ 9, stk. 1", "9", 4⟩, ⟨"§ 9, stk. 1", "9", 5⟩, ⟨"§ 9, stk. 1", "9", 6⟩, ⟨"§ 9, stk. 1", "9", 7⟩, ⟨"§ 9, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 3", "1", 0⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 10", "2", 1⟩, ⟨"§ 11", "15", 0⟩, ⟨"§ 11", "17", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 15, stk. 5", "9", 0⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 5", "17", 4⟩, ⟨"§ 18", "8", 0⟩, ⟨"§ 20", "21", 0⟩, ⟨"§ 20", "10", 0⟩, ⟨"§ 21, stk. 1", "11", 0⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 21, stk. 1", "25", 0⟩, ⟨"§ 21, stk. 1", "26", 0⟩, ⟨"§ 21, stk. 1", "28", 0⟩, ⟨"§ 22", "11", 1⟩, ⟨"§ 23, stk. 1", "17", 4⟩, ⟨"§ 24", "22", 0⟩, ⟨"§ 24", "23", 0⟩, ⟨"§ 25, stk. 1", "11", 1⟩, ⟨"§ 26", "11", 1⟩, ⟨"§ 28", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170114105

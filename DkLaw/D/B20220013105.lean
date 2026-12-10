import DkLaw.Basic

namespace DkLaw.D.B20220013105
open DkLaw

def law : Law :=
  ⟨"B20220013105", "/eli/lta/2022/131", "BEKH",
   "Bekendtgørelse om tilskud til kvælstofreducerende virkemidler for planperioden 2022/2023 m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 9, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 6, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 3, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf))) "32" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 2", "8", 3⟩, ⟨"§ 2", "11", 1⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 3", "30", 3⟩, ⟨"§ 6, stk. 2", "13", 3⟩, ⟨"§ 6, stk. 2", "13", 4⟩, ⟨"§ 8, stk. 3", "3", 0⟩, ⟨"§ 8, stk. 3", "8", 4⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 5", "7", 0⟩, ⟨"§ 9, stk. 1", "6", 1⟩, ⟨"§ 9, stk. 2", "13", 1⟩, ⟨"§ 10, stk. 1", "1", 3⟩, ⟨"§ 10, stk. 3", "6", 3⟩, ⟨"§ 10, stk. 3", "6", 4⟩, ⟨"§ 11, stk. 1", "1", 3⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "8", 3⟩, ⟨"§ 11, stk. 1", "8", 4⟩, ⟨"§ 11, stk. 1", "8", 5⟩, ⟨"§ 11, stk. 2", "3", 0⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 12, stk. 4", "1", 3⟩, ⟨"§ 12, stk. 4", "1", 2⟩, ⟨"§ 12, stk. 4", "12", 7⟩, ⟨"§ 12, stk. 5", "12", 8⟩, ⟨"§ 12, stk. 6", "5", 0⟩, ⟨"§ 12, stk. 6", "12", 7⟩, ⟨"§ 12, stk. 6", "12", 8⟩, ⟨"§ 12, stk. 6", "12", 9⟩, ⟨"§ 12, stk. 9", "12", 5⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "1", 2⟩, ⟨"§ 13, stk. 3", "16", 2⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 4", "1", 2⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 14", "1", 3⟩, ⟨"§ 15", "1", 3⟩, ⟨"§ 16, stk. 1", "1", 2⟩, ⟨"§ 16, stk. 2", "13", 3⟩, ⟨"§ 17, stk. 1", "17", 4⟩, ⟨"§ 17, stk. 5", "17", 4⟩, ⟨"§ 18, stk. 1", "1", 2⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "16", 1⟩, ⟨"§ 18, stk. 2", "17", 5⟩, ⟨"§ 20", "3", 0⟩, ⟨"§ 23, stk. 1", "19", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24", "25", 0⟩, ⟨"§ 24", "2", 0⟩, ⟨"§ 25, stk. 1", "3", 0⟩, ⟨"§ 27", "25", 0⟩, ⟨"§ 28", "1", 3⟩, ⟨"§ 28", "15", 0⟩, ⟨"§ 29", "17", 4⟩, ⟨"§ 29", "18", 2⟩, ⟨"§ 30, stk. 1", "13", 1⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 30, stk. 3", "30", 2⟩, ⟨"§ 31", "28", 0⟩, ⟨"§ 31", "30", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220013105

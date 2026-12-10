import DkLaw.Basic

namespace DkLaw.D.B20230007105
open DkLaw

def law : Law :=
  ⟨"B20230007105", "/eli/lta/2023/71", "BEKH",
   "Bekendtgørelse om tilskud til kvælstofreducerende virkemidler for planperioden 2023/2024 m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 7, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)) "28" ⟨"active", 3, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf))) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 2", "5", 1⟩, ⟨"§ 3", "28", 3⟩, ⟨"§ 4, stk. 2", "11", 1⟩, ⟨"§ 4, stk. 3", "12", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 2", "1", 3⟩, ⟨"§ 6, stk. 2", "1", 2⟩, ⟨"§ 7", "1", 3⟩, ⟨"§ 9, stk. 2", "1", 2⟩, ⟨"§ 9, stk. 3", "1", 2⟩, ⟨"§ 11", "5", 1⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 13", "1", 2⟩, ⟨"§ 15", "9", 2⟩, ⟨"§ 16, stk. 4", "27", 0⟩, ⟨"§ 17, stk. 1", "1", 2⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 1", "11", 0⟩, ⟨"§ 17, stk. 2", "16", 5⟩, ⟨"§ 20", "3", 0⟩, ⟨"§ 22, stk. 1", "18", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23", "24", 0⟩, ⟨"§ 24, stk. 1", "3", 0⟩, ⟨"§ 26", "24", 0⟩, ⟨"§ 28, stk. 1", "9", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 28, stk. 3", "28", 2⟩, ⟨"§ 29", "8", 2⟩, ⟨"§ 29", "27", 0⟩, ⟨"§ 29", "28", 0⟩, ⟨"§ 31, stk. 1", "9", 2⟩, ⟨"§ 31, stk. 1", "9", 3⟩, ⟨"§ 31, stk. 1", "16", 5⟩, ⟨"§ 31, stk. 1", "17", 2⟩, ⟨"§ 31, stk. 1", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230007105

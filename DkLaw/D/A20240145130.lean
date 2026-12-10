import DkLaw.Basic

namespace DkLaw.D.A20240145130
open DkLaw

def law : Law :=
  ⟨"A20240145130", "/eli/lta/2024/1451", "LOVH",
   "Lov om offentlig auktion ved auktionsledere (auktionslederloven)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 5, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 6, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 6, []⟩ .leaf) "27" ⟨"active", 2, []⟩ (.node .leaf "28" ⟨"active", 3, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 3, []⟩ (.node .leaf "31" ⟨"active", 3, []⟩ .leaf))) "32" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 2", "23", 2⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "5", 4⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "5", 4⟩, ⟨"§ 12, stk. 2", "5", 4⟩, ⟨"§ 12, stk. 3", "5", 5⟩, ⟨"§ 12, stk. 3", "8", 0⟩, ⟨"§ 13", "5", 4⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 3", "20", 0⟩, ⟨"§ 21, stk. 2", "26", 2⟩, ⟨"§ 21, stk. 5", "19", 0⟩, ⟨"§ 22, stk. 2", "19", 0⟩, ⟨"§ 23, stk. 1", "19", 0⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 26, stk. 4", "26", 2⟩, ⟨"§ 26, stk. 6", "4", 0⟩, ⟨"§ 29", "28", 0⟩, ⟨"§ 31, stk. 1", "3", 0⟩, ⟨"§ 31, stk. 1", "9", 1⟩, ⟨"§ 31, stk. 1", "16", 1⟩, ⟨"§ 31, stk. 1", "17", 0⟩, ⟨"§ 31, stk. 1", "18", 0⟩, ⟨"§ 31, stk. 1", "19", 1⟩, ⟨"§ 31, stk. 1", "19", 2⟩, ⟨"§ 31, stk. 1", "19", 3⟩, ⟨"§ 31, stk. 1", "20", 0⟩, ⟨"§ 31, stk. 1", "21", 1⟩, ⟨"§ 31, stk. 1", "21", 2⟩, ⟨"§ 31, stk. 1", "22", 0⟩, ⟨"§ 31, stk. 1", "23", 1⟩, ⟨"§ 31, stk. 1", "23", 5⟩, ⟨"§ 31, stk. 1", "24", 0⟩, ⟨"§ 31, stk. 1", "25", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240145130
